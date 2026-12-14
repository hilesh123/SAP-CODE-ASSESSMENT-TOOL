sap.ui.define([
  "sap/ui/core/Control",
  "sap/m/MessageToast",
  "assessment/app/control/CodeViewerUtils"
], function (Control, MessageToast, CodeViewerUtils) {
  "use strict";

  return Control.extend("assessment.app.control.CodeViewer", {
    metadata: {
      properties: {
        code: { type: "string", defaultValue: "" },
        issueLine: { type: "int", defaultValue: 0 },
        issueEndLine: { type: "int", defaultValue: 0 },
        issueLines: { type: "object", defaultValue: null },
        changedLines: { type: "object", defaultValue: null },
        originalLineNumbers: { type: "object", defaultValue: null },
        copyLabel: { type: "string", defaultValue: "Copy code" }
      }
    },

    renderer: {
      apiVersion: 2,
      render: function (renderManager, control) {
        var lines = CodeViewerUtils.splitCodeLines(control.getCode());
        var states;
        try {
          states = CodeViewerUtils.buildLineStates(lines.length, {
            issueLine: control.getIssueLine(),
            issueEndLine: control.getIssueEndLine(),
            issueLines: control.getIssueLines(),
            changedLines: control.getChangedLines(),
            originalLineNumbers: control.getOriginalLineNumbers()
          });
        } catch (error) {
          renderManager.openStart("div", control)
            .class("codeViewer")
            .attr("role", "alert")
            .openEnd();
          renderManager.text("Unable to display code annotations: " + error.message);
          renderManager.close("div");
          return;
        }

        var issueNumbers = states
          .filter(function (state) { return state.issue; })
          .map(function (state) { return state.lineNumber; });
        var maxLineNumber = states.reduce(function (maximum, state) {
          return Math.max(maximum, state.originalLineNumber || 0);
        }, lines.length);
        var digits = String(Math.max(maxLineNumber, 1)).length;
        control._firstIssueLine = issueNumbers[0] || 0;

        renderManager.openStart("div", control)
          .class("codeViewer")
          .openEnd();
        renderManager.openStart("div")
          .class("codeViewer-toolbar")
          .openEnd();
        issueNumbers.forEach(function (lineNumber) {
          renderManager.openStart("button")
            .class("codeViewer-issueLink")
            .attr("type", "button")
            .attr("data-issue-line", String(lineNumber))
            .attr("aria-label", "Issue on line " + lineNumber)
            .openEnd();
          renderManager.text("Issue line: " + lineNumber);
          renderManager.close("button");
        });
        renderManager.openStart("button")
          .class("codeViewer-copy")
          .attr("type", "button")
          .attr("aria-label", control.getCopyLabel() + " without line numbers")
          .openEnd();
        renderManager.text(control.getCopyLabel());
        renderManager.close("button");
        renderManager.close("div");

        var regionLabel = issueNumbers.length
          ? "Code. Issue on line " + issueNumbers[0]
          : "Code";
        renderManager.openStart("div")
          .class("codeViewer-scroll")
          .attr("role", "region")
          .attr("tabindex", "0")
          .attr("aria-label", regionLabel)
          .openEnd();
        renderManager.openStart("table")
          .class("codeViewer-table")
          .attr("role", "table")
          .attr("style", "--code-gutter-width: " + digits + "ch")
          .openEnd();
        renderManager.openStart("tbody").attr("role", "rowgroup").openEnd();

        states.forEach(function (state, index) {
          var marker = (state.issue ? "!" : "") +
            (state.change === "added" ? "+" : state.change === "changed" ? "~" : "");
          renderManager.openStart("tr")
            .class("codeViewer-row")
            .attr("role", "row")
            .attr("data-line", String(state.lineNumber));
          if (state.issue) renderManager.class("codeViewer-issue");
          if (state.change === "added") renderManager.class("codeViewer-added");
          if (state.change === "changed") renderManager.class("codeViewer-changed");
          if (state.issue) {
            renderManager.attr("aria-label", "Issue on line " + state.lineNumber);
          }
          renderManager.openEnd();

          renderManager.openStart("td")
            .class("codeViewer-gutter")
            .attr("role", "rowheader")
            .attr("aria-hidden", "true")
            .openEnd();
          renderManager.openStart("span").class("codeViewer-marker").openEnd();
          renderManager.text(marker);
          renderManager.close("span");
          renderManager.openStart("span").class("codeViewer-number").openEnd();
          renderManager.text(
            state.originalLineNumber == null ? "" : String(state.originalLineNumber)
          );
          renderManager.close("span");
          renderManager.close("td");

          renderManager.openStart("td")
            .class("codeViewer-code")
            .attr("role", "cell")
            .openEnd();
          renderManager.text(lines[index]);
          renderManager.close("td");
          renderManager.close("tr");
        });

        renderManager.close("tbody");
        renderManager.close("table");
        renderManager.close("div");
        renderManager.close("div");
      }
    },

    onAfterRendering: function () {
      var line = this._firstIssueLine;
      if (!line) return;
      window.requestAnimationFrame(function () {
        window.requestAnimationFrame(function () {
          this._scrollToLine(line, false);
        }.bind(this));
      }.bind(this));
    },

    onclick: function (event) {
      var target = event.target;
      if (!target || typeof target.closest !== "function") return;
      var issueButton = target.closest(".codeViewer-issueLink");
      if (issueButton && this.getDomRef().contains(issueButton)) {
        event.preventDefault();
        this._scrollToLine(Number(issueButton.getAttribute("data-issue-line")), true);
        return;
      }
      var copyButton = target.closest(".codeViewer-copy");
      if (copyButton && this.getDomRef().contains(copyButton)) {
        event.preventDefault();
        this._copyCode();
      }
    },

    _scrollToLine: function (lineNumber, flash) {
      var root = this.getDomRef();
      var scrollArea = root && root.querySelector(".codeViewer-scroll");
      var row = root && root.querySelector('[data-line="' + lineNumber + '"]');
      if (!scrollArea || !row) return;

      var rowTop = row.getBoundingClientRect().top -
        scrollArea.getBoundingClientRect().top + scrollArea.scrollTop;
      scrollArea.scrollTop = rowTop - (scrollArea.clientHeight - row.offsetHeight) / 2;
      if (flash) {
        row.classList.add("codeViewer-flash");
        window.setTimeout(function () {
          row.classList.remove("codeViewer-flash");
        }, 1200);
      }
    },

    _copyCode: function () {
      if (!navigator.clipboard || typeof navigator.clipboard.writeText !== "function") {
        MessageToast.show("Clipboard access is unavailable in this browser.");
        return;
      }
      navigator.clipboard.writeText(this.getCode()).then(function () {
        MessageToast.show("Code copied.");
      }).catch(function (error) {
        MessageToast.show("Unable to copy code: " + error.message);
      });
    }
  });
});
