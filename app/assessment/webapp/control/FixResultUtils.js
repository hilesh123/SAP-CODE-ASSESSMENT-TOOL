(function (root, factory) {
  var api = factory();
  if (typeof module === "object" && module.exports) module.exports = api;
  if (typeof sap !== "undefined" && sap.ui && sap.ui.define) {
    sap.ui.define([], function () {
      return api;
    });
  } else if (root) {
    root.FixResultUtils = api;
  }
})(typeof globalThis !== "undefined" ? globalThis : this, function () {
  "use strict";

  var FIX_TIMEOUT_MS = 300000;
  var FINAL_STATUS = /^(?:FIXED|NEEDS REVIEW|NOT FIXED|NO PROPOSED CODE)(?:\b|,)/;
  var NO_CHANGE_REASON = "No code change proposed.";
  var NO_CHANGE_NOTICE = "No code change proposed. See recommendation.";
  var NO_CHANGE_SCORE_DETAILS = "No change proposed";

  function isUnchangedProposal(currentSource, proposedCode) {
    if (typeof currentSource !== "string" || typeof proposedCode !== "string") return false;
    var normalize = function (source) {
      return source.replace(/\r\n?/g, "\n")
        .split("\n")
        .map(function (line) { return line.replace(/[ \t]+$/, ""); })
        .join("\n")
        .replace(/\n+$/, "");
    };
    return normalize(currentSource) === normalize(proposedCode);
  }

  // Drops ABAP comment lines and trailing "-comments (outside literals), plus blank lines.
  function stripAbapComments(source) {
    return String(source == null ? "" : source)
      .replace(/\r\n?/g, "\n")
      .split("\n")
      .map(function (line) {
        if (/^\*/.test(line)) return "";
        var quote = "";
        for (var index = 0; index < line.length; index++) {
          var char = line[index];
          if (quote) {
            if (char === quote) quote = "";
          } else if (char === "'" || char === "`" || char === "|") {
            quote = char;
          } else if (char === '"') {
            return line.slice(0, index).replace(/\s+$/, "");
          }
        }
        return line.replace(/\s+$/, "");
      })
      .filter(function (line) { return line.trim() !== ""; })
      .join("\n");
  }

  function hasRealCodeChange(originalSource, proposedCode) {
    if (typeof proposedCode !== "string" || !proposedCode.trim()) return false;
    return stripAbapComments(originalSource) !== stripAbapComments(proposedCode);
  }

  // Trims, strips quotes/braces/parentheses and lowercases an ID before comparing.
  function normalizeId(id) {
    return String(id == null ? "" : id)
      .trim()
      .replace(/^[\s'"{(]+|[\s'"})]+$/g, "")
      .toLowerCase();
  }

  var UUID_PATTERN = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

  function isFindingId(id) {
    return UUID_PATTERN.test(normalizeId(id));
  }

  // Finding ID of a binding context: the ID property, else the UUID key in its path.
  function findingIdOf(context) {
    if (!context) return "";
    var id = normalizeId(typeof context.getProperty === "function" ? context.getProperty("ID") : "");
    if (id) return id;
    var path = typeof context.getPath === "function" ? String(context.getPath() || "") : "";
    var match = path.match(/\([^)]*?['"]?([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})['"]?[^)]*\)/i);
    return match ? normalizeId(match[1]) : "";
  }

  function resolveResult(finding) {
    if (!finding || typeof finding !== "object") {
      return { state: "error", message: "Finding result is missing." };
    }

    var status = String(finding.status || "").trim().toUpperCase();
    var resultStatus = String(finding.fixResultStatus || "").trim().toUpperCase();
    var hasCodeField = Object.prototype.hasOwnProperty.call(finding, "proposedCode");
    var code = typeof finding.proposedCode === "string"
      ? finding.proposedCode.trim()
      : "";

    if (status === "FIX REQUESTED") return { state: "pending" };
    if (status === "FIX PROPOSED" || FINAL_STATUS.test(status) || FINAL_STATUS.test(resultStatus)) {
      return code ? { state: "code", code: code } : { state: "no-code" };
    }
    if (!hasCodeField || finding.proposedCode == null) {
      return { state: "error", message: "Fix result is missing proposedCode." };
    }
    return { state: "error", message: "Fix result has no final status." };
  }

  function formatHttpError(status, message) {
    var code = Number(status);
    var reason = String(message || "").trim() || "Request failed.";
    if (reason.indexOf("HTTP ") === 0) return reason;
    return Number.isInteger(code) && code > 0
      ? "HTTP " + code + ": " + reason
      : reason;
  }

  function shouldShowStep(elapsedMilliseconds) {
    return Number(elapsedMilliseconds) >= 5000;
  }

  function hasTimedOut(startedAt, currentTime) {
    return Number(currentTime) - Number(startedAt) >= FIX_TIMEOUT_MS;
  }

  return {
    FIX_TIMEOUT_MS: FIX_TIMEOUT_MS,
    NO_CHANGE_REASON: NO_CHANGE_REASON,
    NO_CHANGE_NOTICE: NO_CHANGE_NOTICE,
    NO_CHANGE_SCORE_DETAILS: NO_CHANGE_SCORE_DETAILS,
    isUnchangedProposal: isUnchangedProposal,
    normalizeId: normalizeId,
    findingIdOf: findingIdOf,
    isFindingId: isFindingId,
    stripAbapComments: stripAbapComments,
    hasRealCodeChange: hasRealCodeChange,
    resolveResult: resolveResult,
    formatHttpError: formatHttpError,
    shouldShowStep: shouldShowStep,
    hasTimedOut: hasTimedOut
  };
});
