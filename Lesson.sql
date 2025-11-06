SELECT 
     ps.PatientId
     ,ps.Ward
     ,ps.Hospital
     ,ps.AdmittedDate 
    ,ps.DischargeDate
    ,ps.tariff
    ,DATEADD(WEEK,-2, AdmittedDate) AS ReminderDate
    ,DATEDIFF(DAY,AdmittedDate, DischargeDate) AS DaysInHospital
FROM PatientStay AS ps
WHERE Hospital IN ('Kingston', 'PRUH')
ORDER BY 
   ps.PatientId DESC

   SELECT
   ps.PatientId
   ,ps.AdmittedDate
   ,ps.dischargedate
   ,h.HospitalType
   ,ps.Hospital
   ,h.Hospital
   FROM Patientstay ps RIGHT JOIN DimHospitalBad h ON ps.Hospital = h.Hospital


   SELECT *From DimHospitalBad
 WHERE h.HospitalType is NULL

--,DischargeDate DESC
--AND Ward in ('Day Surgery', 'General Surgery')
--AND Ward LIKE '%Surgery'
--AND AdmittedDate BETWEEN '2024-02-27' AND '2024-03-01'



--SELECT DATEADD(WEEK,-2, '2025-11-06')


