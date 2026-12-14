sap.ui.define([
  "sap/ui/core/Control",
  "assessment/app/control/AssessmentUtils",
  "assessment/app/control/StatusBadge"
], function (Control, AssessmentUtils, StatusBadge) {
  "use strict";

  return Control.extend("assessment.app.control.AssessmentField", {
    metadata: {
      properties: {
        label: { type: "string", defaultValue: "" },
        value: { type: "any", defaultValue: null },
        exclude: { type: "string", defaultValue: "" },
        badge: { type: "boolean", defaultValue: false },
        category: { type: "boolean", defaultValue: false },
        nextAction: { type: "string", defaultValue: "" },
        evidence: { type: "string", defaultValue: "" },
        useNextStep: { type: "boolean", defaultValue: false }
      }
    },
    renderer: {
      apiVersion: 2,
      render: function (rm, control) {
        var value = control.getUseNextStep()
          ? AssessmentUtils.nextStep(control.getValue(), control.getNextAction(), control.getEvidence())
          : AssessmentUtils.fieldValue(control.getValue(), control.getExclude(), control.getCategory());
        rm.openStart("div", control).class("assessmentField");
        if (!value) rm.attr("hidden", "hidden");
        rm.openEnd();
        rm.openStart("div").class("assessmentField-label").openEnd();
        rm.text(control.getLabel());
        rm.close("div");
        rm.openStart("div").class("assessmentField-value").openEnd();
        if (control.getBadge()) StatusBadge.renderBadge(rm, value);
        else rm.text(value);
        rm.close("div");
        rm.close("div");
      }
    }
  });
});
