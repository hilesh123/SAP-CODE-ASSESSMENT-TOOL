sap.ui.define([
  "sap/ui/core/Control",
  "assessment/app/control/AssessmentUtils"
], function (Control, AssessmentUtils) {
  "use strict";

  function renderBadge(rm, value, control) {
    var badge = AssessmentUtils.status(value);
    if (!badge.text) return;
    rm.openStart("span", control).class("assessmentBadge").class("assessmentBadge--" + badge.tone).openEnd();
    rm.text(badge.text);
    rm.close("span");
  }

  var Badge = Control.extend("assessment.app.control.StatusBadge", {
    metadata: { properties: { value: { type: "string", defaultValue: "" } } },
    renderer: {
      apiVersion: 2,
      render: function (rm, control) { renderBadge(rm, control.getValue(), control); }
    }
  });
  Badge.renderBadge = renderBadge;
  return Badge;
});
