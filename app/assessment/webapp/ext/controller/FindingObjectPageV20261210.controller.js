sap.ui.define([
  "sap/ui/core/mvc/ControllerExtension",
  "sap/m/BusyDialog",
  "sap/m/MessageBox",
  "sap/m/MessageToast",
  "assessment/app/control/FixResultUtils",
  "sap/ui/model/json/JSONModel"
], function (ControllerExtension, BusyDialog, MessageBox, MessageToast, FixResultUtils, JSONModel) {
  "use strict";

  var FIX_TIMEOUT_MS = FixResultUtils.FIX_TIMEOUT_MS;
  var FIX_REQUEST_TIMEOUT_MS = 30000;

  function networkFailure(method, url, status, message) {
    var endpoint;
    try {
      endpoint = new URL(url, window.location.href);
      endpoint.username = "";
      endpoint.password = "";
      endpoint.search = "";
      endpoint.hash = "";
      endpoint = endpoint.href;
    } catch (error) {
      endpoint = "(unknown URL)";
    }
    var detail = String(method || "GET") + " " + endpoint + ": " +
      (status ? "HTTP " + status : "no HTTP response") + ": " + String(message || "Request failed");
    console.error(detail);
    return new Error(detail);
  }

  return ControllerExtension.extend("assessment.app.ext.controller.FindingObjectPageV20261210", {
    override: {
      onInit: function () {
        this._fixPollTimer = null;
        this._fixPollInFlight = false;
        this._fixInProgress = false;
        this._fixAwaitingResult = false;
        this._fixRunId = 0;
        this._fixTerminal = false;
        this._fixTimeoutTimer = null;
        this._fixMessageTimer = null;
        this._fixStartedAt = 0;
        this._fixRequestId = null;
        this._fixRequestStartedAt = 0;
        this._fixTimeoutAttemptStartedAt = 0;
        this._fixUiModel = new JSONModel({ generating: false });
        this.base.getView().setModel(this._fixUiModel, "fixUi");
        this._actionButtonStates = new Map();
        this._xhrRequestInfo = new WeakMap();
        this._fixBusyDialog = new BusyDialog({
          text: "Generating proposed code...",
          showCancelButton: true,
          cancel: this._cancelFix.bind(this)
        });
        this._installNetworkWatchers();
        window.setTimeout(this._updateApproveGuard.bind(this), 500);
      },

      onAfterRendering: function () {
        this._updateApproveGuard();
      },

      onExit: function () {
        this._restoreNetworkWatchers();
        this._finishFix();
        if (this._findingRefreshTimer) {
          window.clearTimeout(this._findingRefreshTimer);
        }
        this._fixBusyDialog.destroy();
      }
    },

    _installNetworkWatchers: function () {
      var controller = this;
      var xhrPrototype = window.XMLHttpRequest.prototype;
      var originalOpen = xhrPrototype.open;
      var originalSend = xhrPrototype.send;
      var originalFetch = window.fetch;
      var wrappedOpen = function (method, url) {
        controller._xhrRequestInfo.set(this, {
          method: String(method),
          url: String(url)
        });
        return originalOpen.apply(this, arguments);
      };
      var wrappedSend = function (body) {
        var request = controller._xhrRequestInfo.get(this);
        var isFixRequest = request &&
          controller._isFixActionRequest(request.method, request.url, body);
        var isDecisionRequest = request &&
          controller._isFindingDecisionAction(request.method, request.url);
        if (isFixRequest) {
          controller._logFixStep("click", request.url);
          if (controller._isFixPending() || !controller._onFixRequestStarted(request.url)) {
            controller._logFixStep("blocked", "a fix request is already pending");
            throw new Error("A fix request is already pending.");
          }
          controller._fixAwaitingResult = true;
          controller._logFixIdFields("wrappedSend (XHR click)");
          controller._logFixStep("invoke", request.url);
          this.setRequestHeader("X-Fix-Request-ID", controller._fixRequestId);
          this.setRequestHeader("X-Fix-Request-Started-At", String(controller._fixRequestStartedAt));
          if (!this.timeout || this.timeout > FIX_REQUEST_TIMEOUT_MS) {
            this.timeout = FIX_REQUEST_TIMEOUT_MS;
          }
          var xhrTimedOut = false;
          this.addEventListener("timeout", function () {
            xhrTimedOut = true;
          }, { once: true });
          this.addEventListener("loadend", function () {
            if (xhrTimedOut) {
              controller._failFix(new Error("Fix request timed out after 30 seconds."), true, false);
              return;
            }
            if (this.status >= 200 && this.status < 300) {
              controller._scheduleFindingRefresh();
            }
            var responseBody = "";
            if (!this.responseType || this.responseType === "text") {
              responseBody = this.responseText;
            } else if (this.responseType === "json") {
              responseBody = JSON.stringify(this.response);
            }
            controller._handleXhrResponse(
              this.status,
              this.statusText,
              responseBody,
              request.method,
              request.url
            );
          }, { once: true });
        }
        if (isDecisionRequest) {
          this.addEventListener("loadend", function () {
            if (this.status >= 200 && this.status < 300) {
              controller._scheduleFindingRefresh();
            }
          }, { once: true });
        }
        try {
          return originalSend.apply(this, arguments);
        } catch (error) {
          var failure = networkFailure(request && request.method, request && request.url, 0, error.message);
          if (isFixRequest) {
            controller._fixAwaitingResult = false;
            controller._failFix(failure, false, false);
          }
          throw error;
        }
      };

      xhrPrototype.open = wrappedOpen;
      xhrPrototype.send = wrappedSend;

      var wrappedFetch;
      if (typeof originalFetch === "function") {
        wrappedFetch = function (input, init) {
          var method = String(
            (init && init.method) || (input && input.method) || "GET"
          );
          var url = typeof input === "string"
            ? input
            : input && (input.url || input.href);
          var body = init && init.body;
          var bodyPromise = null;
          if (typeof body !== "string" && method.toUpperCase() === "POST" &&
              input && typeof input.clone === "function") {
            bodyPromise = input.clone().text().catch(function () {
              return "";
            });
          }

          var isFixRequest = controller._isFixActionRequest(
            method,
            url,
            typeof body === "string" ? body : ""
          );
          if (!isFixRequest && bodyPromise) {
            isFixRequest = controller._isFixActionRequest(method, url, "");
          }
          var isDecisionRequest = controller._isFindingDecisionAction(method, url);
          if (!isFixRequest && !bodyPromise && !isDecisionRequest) {
            return originalFetch.apply(this, arguments);
          }
          var fetchThis = this;
          function send(requestBody) {
            isFixRequest = isFixRequest || controller._isFixActionRequest(method, url, requestBody);
            if (isFixRequest) {
              controller._logFixStep("click", url);
              var started;
              try {
                started = !controller._isFixPending() && controller._onFixRequestStarted(url);
              } catch (startError) {
                return Promise.reject(startError);
              }
              if (!started) {
                controller._logFixStep("blocked", "a fix request is already pending");
                return Promise.reject(new Error("A fix request is already pending."));
              }
              controller._fixAwaitingResult = true;
              controller._logFixIdFields("fetch (click)");
              controller._logFixStep("invoke", url);
            }
            var abortController;
            var originalSignal;
            var abortListener;
            var timeout;
            var timedOut = false;
            var options = init;
            if (isFixRequest) {
              var headers = new window.Headers((init && init.headers) || (input && input.headers) || {});
              headers.set("X-Fix-Request-ID", controller._fixRequestId);
              headers.set("X-Fix-Request-Started-At", String(controller._fixRequestStartedAt));
              abortController = new AbortController();
              originalSignal = (init && init.signal) || (input && input.signal);
              abortListener = function () { abortController.abort(); };
              if (originalSignal) {
                if (originalSignal.aborted) abortListener();
                else originalSignal.addEventListener("abort", abortListener, { once: true });
              }
              options = Object.assign({}, init, {
                headers: headers,
                signal: abortController.signal
              });
              timeout = window.setTimeout(function () {
                timedOut = true;
                abortController.abort();
              }, FIX_REQUEST_TIMEOUT_MS);
            }
            return Promise.resolve().then(function () {
              return originalFetch.call(fetchThis, input, options);
            }).then(function (response) {
              if (isDecisionRequest && response.ok) controller._scheduleFindingRefresh();
              if (!isFixRequest) return response;
              if (response.ok) controller._scheduleFindingRefresh();
              return controller._handleFetchResponse(response, method, url);
            }, function (error) {
              var failure = timedOut
                ? new Error("Fix request timed out after 30 seconds.")
                : error.name === "AbortError" ? error : networkFailure(method, url, 0, error.message);
              if (isFixRequest) controller._failFix(failure, true, false);
              throw error;
            }).finally(function () {
              if (timeout) window.clearTimeout(timeout);
              if (originalSignal) originalSignal.removeEventListener("abort", abortListener);
            });
          }
          return bodyPromise ? bodyPromise.then(send) : send(typeof body === "string" ? body : "");
        };
        window.fetch = wrappedFetch;
      }

      this._networkWatchers = {
        xhrPrototype: xhrPrototype,
        originalOpen: originalOpen,
        originalSend: originalSend,
        wrappedOpen: wrappedOpen,
        wrappedSend: wrappedSend,
        originalFetch: originalFetch,
        wrappedFetch: wrappedFetch
      };
    },

    _restoreNetworkWatchers: function () {
      var watchers = this._networkWatchers;
      if (!watchers) return;
      if (watchers.xhrPrototype.open === watchers.wrappedOpen) {
        watchers.xhrPrototype.open = watchers.originalOpen;
      }
      if (watchers.xhrPrototype.send === watchers.wrappedSend) {
        watchers.xhrPrototype.send = watchers.originalSend;
      }
      if (watchers.wrappedFetch && window.fetch === watchers.wrappedFetch) {
        window.fetch = watchers.originalFetch;
      }
      this._networkWatchers = null;
    },

    _currentContext: function () {
      try {
        return this.base.getView().getBindingContext() || null;
      } catch (error) {
        return null;
      }
    },

    _logFixIdFields: function (caller) {
      var context = this._currentContext();
      if (!context) {
        console.log("[fix-id-fields] no binding context | called from=" + caller);
        return;
      }
      console.log("[fix-id-fields] " + this._idDiagnostics(context, "not requested yet", caller));
    },

    _logFixStep: function (stage, detail) {
      var context = this._currentContext();
      console.log("[fix-" + stage + "]", JSON.stringify({
        findingId: context ? FixResultUtils.findingIdOf(context) : null,
        rule: context ? context.getProperty("rule") || null : null,
        status: context ? context.getProperty("status") || null : null,
        detail: detail || null
      }));
    },

    // The waiting flag is stale when nothing is in progress and the finding is not
    // FIX REQUESTED (cancelled wait, closed error, other finding); it must not block a new fix.
    _isFixPending: function () {
      if (!this._fixAwaitingResult) return false;
      if (this._fixInProgress) return true;
      var context = this._currentContext();
      if (context && context.getProperty("status") === "FIX REQUESTED") return true;
      this._fixAwaitingResult = false;
      return false;
    },

    _isFixActionRequest: function (method, url, body) {
      if (String(method).toUpperCase() !== "POST") return false;
      var request = String(url || "") + "\n" + String(body || "");
      request = request.replace(/%2e/gi, ".").replace(/%2f/gi, "/");
      return /(?:MockAssessmentService\.fix(?:\b|$)|\/fix(?:[/?#\s(]|$))/i.test(request);
    },

    _isFindingDecisionAction: function (method, url) {
      if (String(method).toUpperCase() !== "POST") return false;
      var request = String(url || "").replace(/%2e/gi, ".").replace(/%2f/gi, "/");
      return /(?:MockAssessmentService\.(?:approveFix|rejectFix)(?:\b|$)|\/(?:approveFix|rejectFix)(?:[/?#\s(]|$))/i
        .test(request);
    },

    _scheduleFindingRefresh: function () {
      if (this._findingRefreshTimer) {
        window.clearTimeout(this._findingRefreshTimer);
      }
      this._findingRefreshTimer = window.setTimeout(function () {
        this._refreshFinding()
          .catch(function (error) {
            MessageBox.error(error.message || "Unable to refresh the finding.");
          });
      }.bind(this), 300);
    },

    // The finding ID is resolved once, at the click: context property, UUID key in the
    // context path, then the key in the fix request URL (/Finding(<id>)/...fix).
    _resolveClickFindingId: function (url) {
      var id = FixResultUtils.findingIdOf(this._currentContext());
      if (id) return id;
      var match = String(url || "").match(/Finding\([^)]*?([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})/i);
      return match ? FixResultUtils.normalizeId(match[1]) : "";
    },

    _onFixRequestStarted: function (url) {
      if (this._fixInProgress) return false;
      var findingId = this._resolveClickFindingId(url);
      if (!findingId) {
        var message = this._idDiagnostics(this._currentContext() || {}, undefined, "click");
        this._logFixStep("blocked", "finding ID not available");
        MessageBox.error(message);
        throw new Error(message);
      }
      if (!window.crypto || typeof window.crypto.randomUUID !== "function") {
        throw new Error("Secure request IDs are unavailable in this browser.");
      }
      this._fixFindingID = findingId;
      this._fixRequestId = window.crypto.randomUUID();
      this._fixRequestStartedAt = Date.now();
      this._fixStartedAt = this._fixRequestStartedAt;
      this._setFixGenerating(true);
      this._beginFixWait();
      return true;
    },

    _beginFixWait: function () {
      this._fixInProgress = true;
      this._fixRunId++;
      this._fixTerminal = false;
      this._fixTimeoutAttemptStartedAt = Date.now();
      this._fixBusyDialog.setText("Waiting for the fix agent (0s)");
      this._setActionButtonsEnabled(false);
      var attemptStartedAt = this._fixTimeoutAttemptStartedAt;
      var timeoutFix = function () {
        var now = Date.now();
        if (!FixResultUtils.hasTimedOut(attemptStartedAt, now)) {
          this._fixTimeoutTimer = window.setTimeout(
            timeoutFix,
            Math.max(1, FIX_TIMEOUT_MS - (now - attemptStartedAt))
          );
          return;
        }
        this._failFix(new Error("Fix agent timed out after " + (FIX_TIMEOUT_MS / 1000) + " seconds."), true);
      }.bind(this);
      this._fixTimeoutTimer = window.setTimeout(timeoutFix, FIX_TIMEOUT_MS);
      this._fixMessageTimer = window.setInterval(function () {
        if (this._fixInProgress && !this._fixTerminal) {
          var elapsed = Math.floor((Date.now() - this._fixStartedAt) / 1000);
          this._fixBusyDialog.setText("Waiting for the fix agent (" + elapsed + "s)");
        }
      }.bind(this), 1000);
    },

    _setFixGenerating: function (generating) {
      if (this._fixUiModel) {
        this._fixUiModel.setProperty("/generating", generating);
      }
    },

    _resumeFixWait: function () {
      if (this._fixInProgress) return;
      if (!this._fixRequestId || !this._fixFindingID) {
        this._retryFix();
        return;
      }
      this._setFixGenerating(true);
      this._beginFixWait();
      this._fixBusyDialog.open();
      this._scheduleFixPoll();
    },

    _onFixRequestFinished: function () {
      if (!this._fixInProgress || this._fixTerminal) return;
      this._stopFixPolling();
      this._fixPollTimer = window.setTimeout(this._pollFinding.bind(this), 0);
    },

    _handleFetchResponse: function (response, method, url) {
      return response.clone().text().then(function (body) {
        var embeddedError = body.match(/HTTP\/1\.[01]\s+([45]\d{2})/i);
        this._logFixStep("done", method + " " + response.status);
        if (!response.ok || embeddedError) {
          this._fixAwaitingResult = false;
          var message = this._extractFixErrorMessage(
            body,
            response.statusText,
            response.status,
            embeddedError && embeddedError[1]
          );
          this._failFix(networkFailure(method, url, embeddedError && embeddedError[1] || response.status, message), false, false);
        } else {
          this._onFixRequestFinished();
        }
        return response;
      }.bind(this)).catch(function (error) {
        this._failFix(error, true, response.ok);
        return response;
      }.bind(this));
    },

    _handleXhrResponse: function (status, statusText, body, method, url) {
      this._logFixStep("done", method + " " + status);
      var embeddedError = String(body || "").match(/HTTP\/1\.[01]\s+([45]\d{2})/i);
      if (status < 200 || status >= 300 || embeddedError) {
        if (status) this._fixAwaitingResult = false;
        var message = this._extractFixErrorMessage(
          body,
          statusText,
          status,
          embeddedError && embeddedError[1]
        );
        this._failFix(networkFailure(method, url, embeddedError && embeddedError[1] || status, message), !status, false);
      } else {
        this._onFixRequestFinished();
      }
    },

    _extractFixErrorMessage: function (body, statusText, status, embeddedStatus) {
      var message;
      try {
        var payload = JSON.parse(body);
        message = payload.error && payload.error.message;
        if (message && typeof message === "object") {
          message = message.value || message.message;
        }
      } catch (error) {
        message = null;
      }
      return FixResultUtils.formatHttpError(
        embeddedStatus || status,
        message || statusText || "Fix request failed."
      );
    },

    _pollFinding: function () {
      this._fixPollTimer = null;
      if (!this._fixInProgress) return;
      if (this._fixPollInFlight) {
        this._scheduleFixPoll();
        return;
      }
      if (!this._viewShowsFixedFinding()) {
        this._finishFix();
        return;
      }

      this._fixPollInFlight = true;
      var runId = this._fixRunId;
      var completed = false;
      var failure = null;
      var contextChanged = false;
      var hasProposedCode = false;
      return Promise.resolve().then(function () {
        return this._withPollTimeout(this._readFixState("_pollFinding"));
      }.bind(this)).then(function (state) {
        if (!this._fixInProgress || this._fixRunId !== runId) return;
        if (!this._viewShowsFixedFinding()) {
          contextChanged = true;
          return;
        }
        var resultRequestId = state.fixResultRequestId;
        var errorRequestId = state.fixErrorRequestId;
        // A request stored with a later start time is newer than this one; follow it.
        var storedStart = Date.parse(state.fixRequestStartedAt);
        if (state.fixRequestId && state.fixRequestId !== this._fixRequestId &&
          Number.isFinite(storedStart) && storedStart > this._fixRequestStartedAt) {
          this._fixRequestId = state.fixRequestId;
          this._fixRequestStartedAt = storedStart;
        }
        var resultIsCurrent = !!resultRequestId && resultRequestId === this._fixRequestId;
        var errorIsCurrent = !!errorRequestId && errorRequestId === this._fixRequestId;
        console.log("[fix-poll]", JSON.stringify({
          findingId: this._fixFindingID,
          fixResultRequestId: resultRequestId || null,
          requestId: this._fixRequestId,
          status: state.status,
          resultTimestamp: state.fixResultDeliveredAt || null,
          elapsedSeconds: Math.floor((Date.now() - this._fixRequestStartedAt) / 1000)
        }));
        if (errorIsCurrent) {
          failure = new Error(state.fixErrorMessage || "Fix result delivery failed.");
          this._fixAwaitingResult = false;
        } else if (resultIsCurrent) {
          completed = true;
          return this._refreshFinding().then(function () {
            var refreshed = this.base.getView().getBindingContext();
            hasProposedCode = !!(refreshed && (
              refreshed.getProperty("proposedCode") ||
              refreshed.getProperty("proposedCodeSection") ||
              refreshed.getProperty("proposedCodeDiff")
            ));
          }.bind(this));
        }
      }.bind(this)).catch(function (error) {
        if (!this._fixInProgress || this._fixRunId !== runId) return;
        completed = false;
        failure = new Error(FixResultUtils.formatHttpError(
          error && (error.status || error.statusCode),
          error && error.message
        ));
      }.bind(this)).finally(function () {
        this._fixPollInFlight = false;
        if (!this._fixInProgress || this._fixRunId !== runId) return;
        if (contextChanged || completed || failure) {
          try {
            this._setFixGenerating(false);
            if (completed) {
              this._fixAwaitingResult = false;
              this._scrollToProposedCode();
            }
          } finally {
            this._finishFix();
          }
          if (completed) {
            MessageToast.show(hasProposedCode
              ? "Proposed code generated"
              : "Fix result delivered");
          } else if (failure && !contextChanged) {
            this._fixTerminal = true;
            this._showFixError(failure.message, this._fixAwaitingResult);
          }
        } else {
          this._fixBusyDialog.open();
          this._scheduleFixPoll();
        }
      }.bind(this));
    },

    // A hung poll call must not keep the wait alive; single calls are limited to 30 seconds.
    _withPollTimeout: function (promise) {
      var timer;
      var timeout = new Promise(function (resolve, reject) {
        timer = window.setTimeout(function () {
          reject(new Error("Status check timed out after " + (FIX_REQUEST_TIMEOUT_MS / 1000) + " seconds."));
        }, FIX_REQUEST_TIMEOUT_MS);
      });
      return Promise.race([promise, timeout]).finally(function () {
        window.clearTimeout(timer);
      });
    },

    _scheduleFixPoll: function () {
      if (!this._fixInProgress || this._fixPollTimer) return;
      this._fixPollTimer = window.setTimeout(this._pollFinding.bind(this), 2000);
    },

    _failFix: function (error, resumeWaiting, showError) {
      if (!this._fixInProgress || this._fixTerminal) return;
      var message = error && error.message ||
        "Fix generation failed. Please try again.";
      this._fixTerminal = true;
      this._finishFix();
      if (showError !== false) this._showFixError(message, resumeWaiting);
    },

    _showFixError: function (message, resumeWaiting) {
      MessageBox.error(message, {
        actions: [MessageBox.Action.RETRY, MessageBox.Action.CLOSE],
        onClose: function (action) {
          if (action === MessageBox.Action.RETRY) {
            if (resumeWaiting || this._fixAwaitingResult) {
              this._resumeFixWait();
            } else {
              this._retryFix();
            }
          }
        }.bind(this)
      });
    },

    _cancelFix: function () {
      if (!this._fixInProgress || this._fixTerminal) return;
      this._fixTerminal = true;
      this._finishFix();
      MessageToast.show("Stopped waiting for the fix result.");
    },

    _retryFix: function () {
      var button = this.base.getView().findAggregatedObjects(true, function (control) {
        return control.isA("sap.m.Button") && control.getText() === "Fix with AI";
      })[0];
      if (!button) {
        MessageBox.error("Unable to find the Fix with AI action. Refresh the page and try again.");
        return;
      }
      button.firePress();
    },

    _updateApproveGuard: function () {
      var context = this.base.getView().getBindingContext();
      if (!context) return;
      var isRetirementCandidate = context.getProperty("outcome") === "RETIRE_CANDIDATE";
      var verified = String(context.getProperty("aiVerified") || "");
      var verifiedOk = /\bsyntax\s+(?:check\s+)?(?:passed|ok)\b/i.test(verified) &&
        /(?:ATC\s+re-run\b.*\bfinding\s+resolved\b|ATC\s+resolved|finding\s+resolved\b)/i.test(verified);
      var confidence = String(context.getProperty("aiConfidence") || "").toUpperCase();
      var status = String(context.getProperty("status") || "");
      var noChangeProposed = context.getProperty("fixResultReason") === FixResultUtils.NO_CHANGE_REASON ||
        (!!context.getProperty("proposedCode") && !FixResultUtils.hasRealCodeChange(
          context.getProperty("sourceCode"),
          context.getProperty("proposedCode")
        ));
      var hasProposedCode = !noChangeProposed && !!(context.getProperty("proposedCode") ||
        context.getProperty("proposedCodeSection") || context.getProperty("proposedCodeDiff"));
      var buttons = this.base.getView().findAggregatedObjects(true, function (control) {
        return control.isA("sap.m.Button") &&
          ["Approve", "Owner confirmed, retire"].indexOf(control.getText()) !== -1;
      });
      buttons.forEach(function (button) {
        button.setText(isRetirementCandidate ? "Owner confirmed, retire" : "Approve");
        button.setVisible(isRetirementCandidate || hasProposedCode);
        var enabled = isRetirementCandidate
          ? status === "FIX PROPOSED"
          : !noChangeProposed && verifiedOk && confidence !== "LOW";
        button.setEnabled(enabled);
        button.setTooltip(enabled ? "" : isRetirementCandidate
          ? "Available when the retirement proposal is ready."
          : noChangeProposed
            ? FixResultUtils.NO_CHANGE_NOTICE
            : "Available after syntax and ATC checks pass and confidence is not low.");
      });
    },

    _setActionButtonsEnabled: function (enabled) {
      var labels = ["Fix with AI", "Approve", "Owner confirmed, retire", "Reject"];
      var buttons = this.base.getView().findAggregatedObjects(true, function (control) {
        return control.isA("sap.m.Button") && labels.indexOf(control.getText()) !== -1;
      });
      if (enabled) {
       var context = this.base.getView().getBindingContext();
       var pending = this._isFixPending();
        this._actionButtonStates.forEach(function (wasEnabled, button) {
         button.setEnabled(wasEnabled && !(pending && button.getText() === "Fix with AI"));
        });
        this._actionButtonStates.clear();
        return;
      }
      buttons.forEach(function (button) {
        if (!this._actionButtonStates.has(button)) {
          this._actionButtonStates.set(button, button.getEnabled());
        }
        button.setEnabled(false);
      }.bind(this));
    },

    _finishFix: function () {
      this._fixInProgress = false;
      this._stopFixPolling();
      if (this._fixTimeoutTimer) {
        window.clearTimeout(this._fixTimeoutTimer);
      }
      this._fixTimeoutTimer = null;
      if (this._fixMessageTimer) {
        window.clearInterval(this._fixMessageTimer);
      }
      this._fixMessageTimer = null;
      try {
        this._fixBusyDialog.close();
      } finally {
        this._setFixGenerating(false);
        this._setActionButtonsEnabled(true);
        // BusyDialog ignores close() while it is still opening, so confirm it closed.
        window.setTimeout(function () {
          if (!this._fixInProgress && this._fixBusyDialog && this._fixBusyDialog.isOpen()) {
            this._fixBusyDialog.close();
          }
        }.bind(this), 400);
      }
    },

    _scrollToProposedCode: function () {
      var card = this.base.getView().findAggregatedObjects(true, function (control) {
        return control.hasStyleClass && control.hasStyleClass("proposedCodeCard");
      })[0];
      window.requestAnimationFrame(function () {
        var element = card && card.getDomRef();
        if (element) element.scrollIntoView({ behavior: "smooth", block: "start" });
      });
    },

    // Unbound fix fields are never in the OData context cache, so requestSideEffects
    // cannot refresh them. Read them with a fresh $select, like a page reload does.
    // Reads with the ID stored at the click, never with the view's current context.
    _readFixState: function (caller) {
      var findingId = FixResultUtils.normalizeId(this._fixFindingID);
      var view = this.base.getView();
      var context = view.getBindingContext();
      if (!findingId) {
        var details = this._idDiagnostics(context || {}, undefined, "_readFixState <- " + (caller || "unknown"));
        console.warn("[fix-id] " + details);
        return Promise.reject(new Error(details));
      }
      var model = context && typeof context.getModel === "function"
        ? context.getModel()
        : typeof view.getModel === "function" ? view.getModel() : null;
      if (!model) return Promise.reject(new Error("Finding model is not available"));
      var binding = model.bindContext("/Finding(" + findingId + ")", null, {
        $select: [
          "ID", "status", "fixRequestId", "fixRequestStartedAt",
          "fixResultRequestId", "fixResultDeliveredAt",
          "fixErrorRequestId", "fixErrorAt", "fixErrorMessage"
        ]
      });
      return binding.requestObject().finally(function () {
        binding.destroy();
      });
    },

    // False when the page moved to a different finding or has no context at all.
    // A context without an ID property is not a different finding.
    _viewShowsFixedFinding: function () {
      var context = this._currentContext();
      if (!context) return false;
      var shownId = FixResultUtils.findingIdOf(context);
      return !shownId || shownId === this._fixFindingID;
    },

    // TEMPORARY diagnostics: shows the values the ID lookup sees. Never includes source code.
    _idDiagnostics: function (context, requested, caller) {
      function text(value) {
        return value === undefined ? "undefined" : value === null ? "null" : String(value);
      }
      var path;
      var idProperty;
      try { path = typeof context.getPath === "function" ? context.getPath() : undefined; } catch (e) { path = "error: " + e.message; }
      try { idProperty = typeof context.getProperty === "function" ? context.getProperty("ID") : undefined; } catch (e) { idProperty = "error: " + e.message; }
      return "Finding ID is not available or invalid"
        + " | path=" + text(path)
        + " | idProperty=" + text(idProperty)
        + " | read=" + text(FixResultUtils.findingIdOf(context))
        + " | requested=" + text(requested)
        + " | stored=" + text(this._fixFindingID)
        + " | called from=" + text(caller);
    },

    _refreshFinding: function () {
      var context = this.base.getView().getBindingContext();
      if (!context || typeof context.requestSideEffects !== "function") {
        return Promise.reject(new Error("Finding context cannot request side effects"));
      }
      var request = context.requestSideEffects([
        { $PropertyPath: "ID" },
        { $PropertyPath: "object_name" },
        { $PropertyPath: "category" },
        { $PropertyPath: "severity" },
        { $PropertyPath: "rule" },
        { $PropertyPath: "line" },
        { $PropertyPath: "endLine" },
        { $PropertyPath: "message" },
        { $PropertyPath: "status" },
        { $PropertyPath: "fixRequestId" },
        { $PropertyPath: "fixRequestStartedAt" },
        { $PropertyPath: "fixResultRequestId" },
        { $PropertyPath: "fixResultDeliveredAt" },
        { $PropertyPath: "fixErrorRequestId" },
        { $PropertyPath: "fixErrorAt" },
        { $PropertyPath: "fixErrorMessage" },
        { $PropertyPath: "sourceCode" },
        { $PropertyPath: "problemCode" },
        { $PropertyPath: "proposedCode" },
        { $PropertyPath: "proposedCodeSection" },
        { $PropertyPath: "proposedCodeLineNumbers" },
        { $PropertyPath: "proposedCodeDiff" },
        { $PropertyPath: "changedLines" },
        { $PropertyPath: "proposedCodeNotice" },
        { $PropertyPath: "fixResultStatus" },
        { $PropertyPath: "fixResultReason" },
        { $PropertyPath: "fixNextAction" },
        { $PropertyPath: "fixResultTag" },
        { $PropertyPath: "programPurpose" },
        { $PropertyPath: "outcome" },
        { $PropertyPath: "retirementEvidence" },
        { $PropertyPath: "ownerQuestions" },
        { $PropertyPath: "aiAction" },
        { $PropertyPath: "aiRisk" },
        { $PropertyPath: "aiVerified" },
        { $PropertyPath: "aiChange" },
        { $PropertyPath: "aiAssumed" },
        { $PropertyPath: "aiRecommendation" },
        { $PropertyPath: "aiConfidence" },
        { $PropertyPath: "aiConfidenceReason" },
        { $PropertyPath: "aiRecommendedAction" },
        { $PropertyPath: "aiRiskCrit" },
        { $PropertyPath: "aiConfidenceCrit" },
        { $PropertyPath: "fixScore" },
        { $PropertyPath: "fixScoreBand" },
        { $PropertyPath: "fixScoreDetails" },
        { $PropertyPath: "fixScoreCrit" }
      ]);
      return request.then(function () {
        this._updateApproveGuard();
        return request;
      }.bind(this));
    },

    _stopFixPolling: function () {
      if (this._fixPollTimer) {
        window.clearTimeout(this._fixPollTimer);
      }
      this._fixPollTimer = null;
    }
  });
});
