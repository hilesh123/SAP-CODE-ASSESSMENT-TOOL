namespace assessment.mock;



entity ObjectVersion {
  key objectName: String(30);
  key versionNo: Integer;
  source: LargeString;
  sourceHash: String(64);
  changedBy: String(255);
  reason: String(255);
  createdAt: Timestamp;
}

entity MockUsage {
  key objectName: String(30);
  runs90d: Integer;
  lastUsed: Date;
}

entity MockDependency {
  key objectName: String(30);
  key dependsOn: String(30);
  dependencyType: String(30);
}

entity CleanCoreLevelValue {
  key code: String(1);
}

entity OverallStatusValue {
  key code: String(20);
}

entity MockObject {
  key name           : String;
      objectType     : String;
      packageName    : String;
      ownerName      : String(255);
      currentVersion : Integer;
      findings       : Composition of many Finding on findings.object = $self;
      coreFindings   : Association to many Finding on coreFindings.object = $self and coreFindings.category = 'CLEAN_CORE';
      atcFindings    : Association to many Finding on atcFindings.object = $self and atcFindings.category = 'ATC';
      perfFindings   : Association to many Finding on perfFindings.object = $self and perfFindings.category = 'PERFORMANCE';
      secFindings    : Association to many Finding on secFindings.object = $self and secFindings.category = 'SECURITY';
      virtual coreCount  : Integer;
      virtual atcCount   : Integer;
      virtual perfCount  : Integer;
      virtual secCount   : Integer;
      overallStatus : String(20);
      overallCrit   : Integer;
      cleanCoreLevel: String(1);
      cleanCoreCrit : Integer;
}

entity PackageValue as select from MockObject {
  key packageName as code
} where packageName is not null
group by packageName;

entity ProgramTypeValue as select from MockObject {
  key objectType as code
} where objectType is not null
group by objectType;

entity Finding {
  key ID           : UUID;
      object       : Association to MockObject;
      includeName  : String;
      methodName   : String;
      category     : String;
      rule         : String;
      severity     : String;
      line         : Integer;
      endLine      : Integer;
      replacesFrom : Integer;
      replacesTo   : Integer;
      statement    : LargeString;
      message      : String;
      status       : String default 'OPEN';
      fixRequestId : UUID;
      fixRequestStartedAt : Timestamp;
      fixResultRequestId : UUID;
      fixResultDeliveredAt : Timestamp;
      fixErrorRequestId : UUID;
      fixErrorAt : Timestamp;
      fixErrorMessage : LargeString;
      targetSystem : String(20);
      targetRelease: String(100);
      suggestedFix : String;
      sourceCode   : LargeString;
      virtual currentCode : LargeString;
      problemCode  : String;
      proposedCode : LargeString;
      proposedCodeSection : LargeString;
      proposedCodeLineNumbers : LargeString;
      proposedCodeDiff : LargeString;
      issueLines   : LargeString;
      changedLines : LargeString;
      virtual proposedCodeNotice : String;
      virtual fixResultStatus : String;
      virtual fixResultReason : LargeString;
      virtual fixNextAction : LargeString;
      virtual fixResultTag : String;
      virtual testMode : Boolean;
      aiAction     : String(100);
      aiRisk       : String(100);
      aiVerified   : String(100);
      aiChange     : LargeString;
      aiAssumed    : String(500);
      aiRecommendation : LargeString;
      virtual aiRiskCrit : Integer;
      aiConfidence : String(20);
      aiConfidenceCrit : Integer;
      aiConfidenceReason : String(500);
      aiRecommendedAction : String(100);
      programPurpose : LargeString;
      outcome : String(100);
      retirementEvidence : LargeString;
      ownerQuestions : LargeString;
      virtual fixScore : Integer;
      virtual fixScoreBand : String(6);
      virtual fixScoreDetails : LargeString;
      virtual fixScoreCrit : Integer;
      decisionComment : String(1000);
      cleanCoreLevel : String(1);
      cleanCoreReason : String(500);
      cleanCoreLevelAfterFix : String(1);
}