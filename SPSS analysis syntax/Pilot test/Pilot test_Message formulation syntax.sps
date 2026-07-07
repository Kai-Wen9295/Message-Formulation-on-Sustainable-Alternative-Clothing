* Encoding: UTF-8.
*Factor Analysis for Brand Attitude

FACTOR
  /VARIABLES Q6_1 Q6_2 Q6_3 Q6_4 Q6_5
  /MISSING LISTWISE 
  /ANALYSIS Q6_1 Q6_2 Q6_3 Q6_4 Q6_5
  /PRINT UNIVARIATE INITIAL CORRELATION SIG KMO EXTRACTION ROTATION
  /FORMAT SORT BLANK(.30)
  /PLOT EIGEN
  /CRITERIA MINEIGEN(1) ITERATE(25)
  /EXTRACTION PAF
  /CRITERIA ITERATE(25) DELTA(0)
  /ROTATION OBLIMIN
  /METHOD=CORRELATION.

*Reliability analysis for brand attitude

RELIABILITY
  /VARIABLES=Q6_1 Q6_2 Q6_3 Q6_4 Q6_5
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE
  /SUMMARY=TOTAL.




*Descriptive analysis

FREQUENCIES VARIABLES=Gender Education Country
  /STATISTICS=STDDEV VARIANCE MEAN MEDIAN MODE
  /ORDER=ANALYSIS.

*Descriptive analysis for age

DESCRIPTIVES VARIABLES=Age_1
  /STATISTICS=MEAN STDDEV VARIANCE MIN MAX.




*Recode Gain Loss condition

DATASET ACTIVATE DataSet1.
COMPUTE GainLoss=(FL_12_DO_LosswithSelf = 1) OR (FL_12_DO_LosswithOther = 1).
EXECUTE.

*Recode gain and loss

RECODE GainLoss (1=1) (ELSE=0).
EXECUTE.

*Recode Self Other condition

COMPUTE SelfOther=(FL_12_DO_LosswithSelf = 1) OR (FL_12_DO_GainwithSelf = 1).
EXECUTE.

*Recode Self and Other 

RECODE SelfOther (1=1) (ELSE=0).
EXECUTE.



* Define Variable Properties.
*GainLoss.
VALUE LABELS GainLoss
  .00 'Gain'
  1.00 'Loss'.
EXECUTE.

* Define Variable Properties.
*SelfOther.
VALUE LABELS SelfOther
  .00 'Other'
  1.00 'Self'.
EXECUTE.


*Manipulation independent samples t-test for self benefit
   
T-TEST GROUPS=SelfOther(1 0)
  /MISSING=ANALYSIS
  /VARIABLES=Self_1
  /ES DISPLAY(TRUE)
  /CRITERIA=CI(.95).

*Manipulation independent samples t-test for other benefit

T-TEST GROUPS=SelfOther(1 0)
  /MISSING=ANALYSIS
  /VARIABLES=Other_1
  /ES DISPLAY(TRUE)
  /CRITERIA=CI(.95).

*Manipulation independent samples t-test for message framing
    
T-TEST GROUPS=GainLoss(1 0)
  /MISSING=ANALYSIS
  /VARIABLES=Message_framing_1
  /ES DISPLAY(TRUE)
  /CRITERIA=CI(.95).
