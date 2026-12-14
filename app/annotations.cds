using MockAssessmentService as service from '../srv/mock-assessment-service';

annotate service.MockObject with @(
  Capabilities.InsertRestrictions.Insertable: false,
  Capabilities.DeleteRestrictions.Deletable: false,
  UI.HeaderInfo: {
    TypeName: 'Object', TypeNamePlural: 'Objects',
    Title: { Value: name }, Description: { Value: packageName }
  },
  Capabilities.TopSupported: true,
  Capabilities.SkipSupported: true,
  Capabilities.SearchRestrictions.Searchable: true,
  UI.SelectionFields: [ cleanCoreLevel, overallStatus, objectType, packageName, ownerName, name ],
  UI.PresentationVariant: {
    SortOrder: [
      { Property: cleanCoreLevel, Descending: true },
      { Property: name, Descending: false }
    ],
    Visualizations: ['@UI.LineItem']
  },
  UI.LineItem: [
    { Value: name, Label: 'Object', @UI.Importance: #High },
    { Value: packageName, Label: 'Package', @UI.Importance: #Medium },
    { Value: objectType, Label: 'Program type', @UI.Importance: #Medium },
    {
      Value: cleanCoreLevel, Label: 'Clean Core Level', Criticality: cleanCoreCrit,
      @UI.Importance: #High
    },
    {
      Value: overallStatus, Label: 'Overall status', Criticality: overallCrit,
      @UI.Importance: #High
    },
    { Value: coreCount, Label: 'Clean Core', @UI.Importance: #Medium },
    { Value: atcCount, Label: 'ATC', @UI.Importance: #Medium },
    { Value: perfCount, Label: 'Performance', @UI.Importance: #Medium },
    { Value: secCount, Label: 'Security', @UI.Importance: #Medium },
    { Value: ownerName, Label: 'Owner', @UI.Importance: #Medium }
  ],
  UI.Identification: [
    { $Type: 'UI.DataFieldForAction', Action: 'MockAssessmentService.fixAll', Label: 'Fix all with AI' }
  ],
  UI.FieldGroup #Summary: { Data: [
    { Value: cleanCoreLevel, Label: 'Clean Core Level', Criticality: cleanCoreCrit },
    { Value: name,           Label: 'Object' },
    { Value: objectType,     Label: 'Type' },
    { Value: packageName,    Label: 'Package' },
    { Value: currentVersion, Label: 'Version' },
    { Value: coreCount,      Label: 'Clean Core findings' },
    { Value: atcCount,       Label: 'ATC findings' },
    { Value: perfCount,      Label: 'Performance findings' },
    { Value: secCount,       Label: 'Security findings' },
    { Value: overallStatus,  Label: 'Overall status', Criticality: overallCrit }
  ]},
  UI.Facets: [
    { $Type: 'UI.ReferenceFacet', Label: 'Summary', Target: '@UI.FieldGroup#Summary' },
    { $Type: 'UI.ReferenceFacet', Label: 'Clean Core', Target: 'coreFindings/@UI.LineItem#byObject' },
    { $Type: 'UI.ReferenceFacet', Label: 'ATC', Target: 'atcFindings/@UI.LineItem#byObject' },
    { $Type: 'UI.ReferenceFacet', Label: 'Performance', Target: 'perfFindings/@UI.LineItem#byObject' },
    { $Type: 'UI.ReferenceFacet', Label: 'Security', Target: 'secFindings/@UI.LineItem#byObject' }
  ]
);

annotate service.MockObject with {
  name @(
    Common.Label: 'Object name',
    Search.defaultSearchElement: true
  );
  objectType @(
    Common.Label: 'Program type',
    Common.ValueList: {
      $Type: 'Common.ValueListType',
      CollectionPath: 'ProgramTypeValues',
      Parameters: [{
        $Type: 'Common.ValueListParameterInOut',
        LocalDataProperty: objectType,
        ValueListProperty: 'code'
      }]
    }
  );
  packageName @(
    Common.Label: 'Package',
    Common.ValueList: {
      $Type: 'Common.ValueListType',
      CollectionPath: 'PackageValues',
      Parameters: [{
        $Type: 'Common.ValueListParameterInOut',
        LocalDataProperty: packageName,
        ValueListProperty: 'code'
      }]
    }
  );
  ownerName @Common.Label: 'Owner';
  cleanCoreLevel @(
    Common.Label: 'Clean Core level',
    Common.ValueListWithFixedValues: true,
    Common.ValueList: {
      $Type: 'Common.ValueListType',
      CollectionPath: 'CleanCoreLevelValues',
      Parameters: [{
        $Type: 'Common.ValueListParameterInOut',
        LocalDataProperty: cleanCoreLevel,
        ValueListProperty: 'code'
      }]
    }
  );
  overallStatus @(
    Common.Label: 'Overall status',
    Common.ValueListWithFixedValues: true,
    Common.ValueList: {
      $Type: 'Common.ValueListType',
      CollectionPath: 'OverallStatusValues',
      Parameters: [{
        $Type: 'Common.ValueListParameterInOut',
        LocalDataProperty: overallStatus,
        ValueListProperty: 'code'
      }]
    }
  );
};

annotate service.Finding with @(
  Capabilities.InsertRestrictions.Insertable: false,
  Capabilities.DeleteRestrictions.Deletable: false,
  UI.HeaderInfo: {
    TypeName: 'Finding', TypeNamePlural: 'Findings',
    Title: { Value: rule }, Description: { Value: object_name }
  },
  UI.HeaderFacets: [],
  UI.DataPoint #FixScore: {
    Value: fixScore,
    Title: 'Fix confidence',
    Criticality: fixScoreCrit,
    Visualization: #Progress,
    TargetValue: 100
  },
  UI.LineItem #byObject: [
    { Value: severity, Label: 'Severity', Criticality: criticality },
    { Value: rule,     Label: 'Rule' },
    { Value: line,     Label: 'Line' },
    { Value: message,  Label: 'Message' },
    { Value: status,   Label: 'Status' },
    { $Type: 'UI.DataFieldForAction', Action: 'MockAssessmentService.fix', Label: 'Fix with AI', Inline: true }
  ],
  UI.LineItem: [
    { Value: object_name, Label: 'Program' },
    { Value: category,    Label: 'Check' },
    { Value: severity,    Label: 'Severity', Criticality: criticality },
    { Value: rule,        Label: 'Rule' },
    { Value: line,        Label: 'Line' },
    { Value: message,     Label: 'Message' },
    { Value: status,      Label: 'Status' },
    { $Type: 'UI.DataFieldForAction', Action: 'MockAssessmentService.fix', Label: 'Fix with AI', Inline: true }
  ],
  UI.Identification: [
    { $Type: 'UI.DataFieldForAction', Action: 'MockAssessmentService.fix', Label: 'Fix with AI' },
    { $Type: 'UI.DataFieldForAction', Action: 'MockAssessmentService.approveFix', Label: 'Approve' },
    { $Type: 'UI.DataFieldForAction', Action: 'MockAssessmentService.rejectFix', Label: 'Reject' }
  ],
  UI.FieldGroup #Details: { Data: [
    { Value: object_name, Label: 'Object' },
    { Value: severity,    Label: 'Severity', Criticality: criticality },
    { Value: line,        Label: 'Line' },
    { Value: status,      Label: 'Status' },
    { Value: category,    Label: 'Check' },
    { Value: programPurpose, Label: 'Program purpose' },
    { Value: outcome,       Label: 'Outcome' },
    { Value: rule,        Label: 'Rule' },
    { Value: message,     Label: 'Message' },
    { Value: suggestedFix, Label: 'How to handle' }
  ]},
  UI.FieldGroup #AI: { Data: [
    { Value: fixResultStatus, Label: 'Result status' },
    { Value: outcome, Label: 'Outcome' },
    { Value: programPurpose, Label: 'Program purpose' },
    { Value: proposedCodeNotice, Label: 'Proposed code' },
    { Value: fixResultReason, Label: 'Reason' },
    { Value: fixNextAction, Label: 'Next action' },
    { Value: fixResultTag, Label: 'Result tag' },
    { Value: aiConfidence, Label: 'Confidence', Criticality: aiConfidenceCrit },
    { Value: aiConfidenceReason, Label: 'Why this confidence' },
    { Value: aiRecommendedAction, Label: 'Recommended action' },
    { Value: aiRisk, Label: 'Risk', Criticality: aiRiskCrit },
    { Value: aiChange, Label: 'What changed' },
    { Value: aiVerified, Label: 'Verification' },
    { Value: aiAssumed, Label: 'Assumptions' },
    { Value: aiRecommendation, Label: 'Recommendation' }
  ]},
  UI.Facets: []
);

annotate service.Finding with actions {
  fix @Common.SideEffects: { TargetProperties: [ '*' ] };
  approveFix @Common.IsActionCritical: true @Common.SideEffects: {
    TargetProperties: [ '*' ]
  };
  rejectFix @Common.SideEffects: { TargetProperties: [ '*' ] };
};

annotate service.MockObject with actions {
  fixAll @Common.SideEffects: {
    TargetEntities: [ coreFindings, atcFindings, perfFindings, secFindings ]
  };
};

annotate service.Finding with {
  sourceCode   @UI.MultiLineText;
  proposedCode @UI.MultiLineText;
  proposedCodeSection @UI.MultiLineText;
  proposedCodeDiff @UI.MultiLineText;
  proposedCodeNotice @UI.MultiLineText;
  programPurpose @UI.MultiLineText;
  retirementEvidence @UI.MultiLineText;
  ownerQuestions @UI.MultiLineText;
  fixResultReason @UI.MultiLineText;
  fixNextAction @UI.MultiLineText;
};