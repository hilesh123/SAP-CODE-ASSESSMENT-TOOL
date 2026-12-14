(function (root, factory) {
  var api = factory();
  if (typeof module === "object" && module.exports) module.exports = api;
  if (typeof sap !== "undefined" && sap.ui && sap.ui.define) {
    sap.ui.define([], function () {
      return api;
    });
  } else if (root) {
    root.CodeViewerUtils = api;
  }
})(typeof globalThis !== "undefined" ? globalThis : this, function () {
  "use strict";

  function parseArray(value, name) {
    if (value == null || value === "") return [];
    if (Array.isArray(value)) return value;
    if (typeof value !== "string") {
      throw new TypeError(name + " must be an array or JSON array");
    }

    var parsed;
    try {
      parsed = JSON.parse(value);
    } catch (error) {
      throw new TypeError(name + " contains invalid JSON");
    }
    if (!Array.isArray(parsed)) {
      throw new TypeError(name + " must contain a JSON array");
    }
    return parsed;
  }

  function splitCodeLines(source) {
    var text = String(source == null ? "" : source);
    var lines = text.split(/\r\n|\n|\r/);
    if (/\r\n$|\n$|\r$/.test(text)) lines.pop();
    return lines;
  }

  function positiveLine(value, name) {
    var line = Number(value);
    if (!Number.isInteger(line) || line < 1) {
      throw new TypeError(name + " must contain positive integer line numbers");
    }
    return line;
  }

  function buildLineStates(lineCount, options) {
    var settings = options || {};
    var issues = new Set();
    var changes = new Map();
    var originalLineNumbers = parseArray(settings.originalLineNumbers, "originalLineNumbers");
    if (originalLineNumbers.length && originalLineNumbers.length !== lineCount) {
      throw new TypeError("originalLineNumbers must match the code line count");
    }
    var first = Number(settings.issueLine);
    var last = Number(settings.issueEndLine);

    if (Number.isInteger(first) && first > 0) {
      if (!Number.isInteger(last) || last < first) last = first;
      for (var line = first; line <= Math.min(last, lineCount); line++) {
        issues.add(line);
      }
    }

    parseArray(settings.issueLines, "issueLines").forEach(function (item) {
      var value = item && typeof item === "object" ? item.line : item;
      var line = positiveLine(value, "issueLines");
      if (line <= lineCount) issues.add(line);
    });

    parseArray(settings.changedLines, "changedLines").forEach(function (item) {
      if (!item || typeof item !== "object") {
        throw new TypeError("changedLines entries must contain line and type");
      }
      var line = positiveLine(item.line, "changedLines");
      var type = item.type === "modified" ? "changed" : item.type;
      if (type !== "added" && type !== "changed") {
        throw new TypeError("changedLines type must be added or changed");
      }
      if (line <= lineCount) changes.set(line, type);
    });

    return Array.from({ length: lineCount }, function (_, index) {
      var lineNumber = index + 1;
      return {
        lineNumber: lineNumber,
        originalLineNumber: originalLineNumbers.length
          ? (originalLineNumbers[index] == null
            ? null
            : positiveLine(originalLineNumbers[index], "originalLineNumbers"))
          : lineNumber,
        issue: issues.has(lineNumber),
        change: changes.get(lineNumber) || null
      };
    });
  }

  return { buildLineStates: buildLineStates, splitCodeLines: splitCodeLines };
});
