using assessment.mock as db from '../db/schema';
using from '../app/annotations';

service MockAssessmentService @(path: '/mock-assessment') {
  @cds.query.limit: { default: 100, max: 500 }
  @cds.redirection.target: true
  entity MockObject as projection on db.MockObject actions {
    action fixAll() returns String;
  };
  @readonly entity CleanCoreLevelValues as projection on db.CleanCoreLevelValue;
  @readonly entity OverallStatusValues as projection on db.OverallStatusValue;
  @cds.redirection.target: false
  @readonly entity PackageValues as projection on db.PackageValue;
  @cds.redirection.target: false
  @readonly entity ProgramTypeValues as projection on db.ProgramTypeValue;
  entity ObjectVersion as projection on db.ObjectVersion;

  entity Finding as projection on db.Finding {
    *,
    case severity when 'HIGH' then 1 when 'MEDIUM' then 2 else 3 end as criticality : Integer
  } actions {
action fix() returns String;
action approveFix(comment : String) returns String;
action rejectFix(comment : String)  returns String;
action refreshFinding()           returns String;
  };

  action getSource(objectName : String) returns String;
  action getFixError(ID : UUID) returns String;
  action submitFix(ID : UUID, fixedSource : LargeString) returns String;
}