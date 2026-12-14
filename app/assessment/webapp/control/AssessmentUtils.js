(function (root, factory) {
  if (typeof sap !== "undefined" && sap.ui && sap.ui.define) {
    sap.ui.define([], factory);
  } else if (typeof module === "object" && module.exports) {
    module.exports = factory();
  }
})(typeof globalThis !== "undefined" ? globalThis : this, function () {
  "use strict";

  function clean(value) {
    var text = String(value == null ? "" : value).trim()
      .replace(/\s*Maximum 25 findings per rule per object\.?/gi, "")
      .trim();
    return /^(?:-|–|not assessed|not provided by the assessment\.?)$/i.test(text) ? "" : text;
  }

  function status(value) {
    var raw = clean(value).replace(/\s*\(mock only\)/gi, "").trim();
    var key = raw.toUpperCase().replace(/_/g, " ");
    if (!key) return { text: "", tone: "neutral" };
    if (/NOT FIXED|MANUAL (?:FIX|WORK)|NEEDS MANUAL/.test(key)) return { text: "Needs manual fix", tone: "warning" };
    if (/NEEDS REVIEW|REVIEW REQUIRED/.test(key)) return { text: "Needs review", tone: "warning" };
    if (/FAILED|FAILURE|ERROR|\bHIGH\b/.test(key)) return { text: sentence(key), tone: "negative" };
    if (/FIXED|PASSED/.test(key)) return { text: sentence(key), tone: "positive" };
    return { text: sentence(key), tone: "neutral" };
  }

  function sentence(value) {
    var text = String(value || "").toLowerCase();
    return text ? text.charAt(0).toUpperCase() + text.slice(1) : "";
  }

  function fieldValue(value, exclude, category) {
    var text = clean(value);
    var omitted = clean(exclude);
    if (omitted) text = clean(text.split(omitted).join(""));
    return category && /^[A-Z_\s]+$/.test(text) ? status(text).text : text;
  }

  function nextStep(recommendation, nextAction, evidence) {
    var primary = clean(recommendation);
    var alternate = clean(nextAction);
    var generic = /^use a released standard api\/bapi/i;
    if (primary && !generic.test(primary)) return primary;
    if (alternate && !generic.test(alternate)) return alternate;
    if (/\b(?:released replacement\s*:\s*none confirmed|no released replacement (?:is )?confirmed)\b/i.test(String(evidence || ""))) {
      return "No released replacement is confirmed; review the direct write.";
    }
    return primary || alternate;
  }

  return { clean: clean, status: status, fieldValue: fieldValue, nextStep: nextStep };
});
