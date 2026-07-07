* Encoding: UTF-8.
*Factor analysis for brand attitude

DATASET ACTIVATE DataSet1.
FACTOR
  /VARIABLES Brand_attitude_1 Brand_attitude_2 Brand_attitude_3 Brand_attitude_4 Brand_attitude_5
  /MISSING LISTWISE 
  /ANALYSIS Brand_attitude_1 Brand_attitude_2 Brand_attitude_3 Brand_attitude_4 Brand_attitude_5
  /PRINT UNIVARIATE INITIAL CORRELATION SIG KMO EXTRACTION ROTATION
  /FORMAT SORT BLANK(.30)
  /PLOT EIGEN
  /CRITERIA MINEIGEN(1) ITERATE(25)
  /EXTRACTION PAF
  /CRITERIA ITERATE(25) DELTA(0)
  /ROTATION OBLIMIN
  /METHOD=CORRELATION.

*Factor analysis for purchase intention

FACTOR
  /VARIABLES Purchase_intention_1 Purchase_intention_2 Purchase_intention_3 Purchase_intention_4
  /MISSING LISTWISE 
  /ANALYSIS Purchase_intention_1 Purchase_intention_2 Purchase_intention_3 Purchase_intention_4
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
  /VARIABLES=Brand_attitude_1 Brand_attitude_2 Brand_attitude_3 Brand_attitude_4 Brand_attitude_5
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE
  /SUMMARY=TOTAL.

*Reliability analysis for purchase intention

RELIABILITY
  /VARIABLES=Purchase_intention_1 Purchase_intention_2 Purchase_intention_3 Purchase_intention_4
  /SCALE('ALL VARIABLES') ALL
  /MODEL=ALPHA
  /STATISTICS=DESCRIPTIVE SCALE
  /SUMMARY=TOTAL.





*Construct scale for brand attitude

COMPUTE BrandAttitude_mean=MEAN(Brand_attitude_1,Brand_attitude_2,Brand_attitude_3,Brand_attitude_4,
    Brand_attitude_5).
EXECUTE.

*Construct scale for purchase intention

COMPUTE PurchaseIntention_mean=MEAN(Purchase_intention_1,Purchase_intention_2,Purchase_intention_3,
    Purchase_intention_4).
EXECUTE.

*Deacriptive analysis

FREQUENCIES VARIABLES=Gender Education Country
  /STATISTICS=MEAN MEDIAN MODE
  /ORDER=ANALYSIS.

*Descriptive analysis for age

DATASET ACTIVATE DataSet1.
DESCRIPTIVES VARIABLES=Age BrandAttitude_mean PurchaseIntention_mean
  /STATISTICS=MEAN STDDEV MIN MAX.



*Recode Gain condition

DATASET ACTIVATE DataSet1.
COMPUTE GainLoss=(FL_12_DO_GainwithSelf = 1) OR (FL_12_DO_GainwithOther = 1).
EXECUTE.

*Recode gain and loss

RECODE GainLoss (1=1) (ELSE=0).
EXECUTE.

*Recode Self condition

COMPUTE SelfOther=(FL_12_DO_LosswithSelf = 1) OR (FL_12_DO_GainwithSelf = 1).
EXECUTE.

*Recode Self and Other 

RECODE SelfOther (1=1) (ELSE=0).
EXECUTE.


* Define Variable Properties.
*GainLoss.
VALUE LABELS GainLoss
  .00 'Loss'
  1.00 'Gain'.
EXECUTE.

* Define Variable Properties.
*SelfOther.
VALUE LABELS SelfOther
  .00 'Other'
  1.00 'Self'.
EXECUTE.


*Compute condition Gain with Self

RECODE FL_12_DO_GainwithSelf (1=1) INTO Gain_Self.
VARIABLE LABELS  Gain_Self 'Gain with Self'.
EXECUTE.

*Compute condition Loss with Self

RECODE FL_12_DO_LosswithSelf (1=2) INTO Loss_Self.
VARIABLE LABELS  Loss_Self 'Loss with Self'.
EXECUTE.

*Compute condition Gain with Other

RECODE FL_12_DO_GainwithOther (1=3) INTO Gain_Other.
VARIABLE LABELS  Gain_Other 'Gain with Other'.
EXECUTE.

*Compute condition Loss with Other

RECODE FL_12_DO_LosswithOther (1=4) INTO Loss_Other.
VARIABLE LABELS  Loss_Other 'Loss with Other'.
EXECUTE.

*Compute webpage condition variable

COMPUTE Webpage_condition=SUM(Gain_Self,Loss_Self,Gain_Other,Loss_Other).
EXECUTE.

* Define Variable Properties.
*Webpage_condition.
VALUE LABELS Webpage_condition
  1.00 'Gain with Self'
  2.00 'Loss with Self'
  3.00 'Gain with Other'
  4.00 'Loss with Other'.
EXECUTE.

*Recode categories for education

RECODE Education (5=1) (6=1) (1=2) (2=2) (7=2) (3=3) (4=3) INTO Education_combined.
VARIABLE LABELS  Education_combined 'Education'.
EXECUTE.

* Define Variable Properties.
*Education_combined.
VALUE LABELS Education_combined
  1.00 'Low level education'
  2.00 'Medium level education'
  3.00 'High  level education'.
EXECUTE.

*Recode Self benefit scale

DATASET ACTIVATE DataSet2.
RECODE Self_1 (2=1) (3=2) (4=3) (5=4) (8=5).
EXECUTE.

*Recode Other benefit scale

RECODE Other_1 (2=1) (3=2) (4=3) (5=4) (8=5).
EXECUTE.

*Recode message framing scale

DATASET ACTIVATE DataSet1.
RECODE Gain_1 Loss_1 (2=1) (3=2) (4=3) (5=4) (8=5) (9=6) (10=7).
EXECUTE.

* Define Variable Properties.
*Self_1.
VALUE LABELS Self_1
  1 '1'
  2 '2'
  3 '3'
  4 '4'
  5 '5'

*Other_1.
VALUE LABELS Other_1
  1 '1'
  2 '2'
  3 '3'
  4 '4'
  5 '5'

*Gain_1.
VALUE LABELS Gain_1
  1 '1'
  2 '2'
  3 '3'
  4 '4'
  5 '5'
  6 '6'
  7 '7'

*Loss_1.
VALUE LABELS Loss_1
  1 '1'
  2 '2'
  3 '3'
  4 '4'
  5 '5'
  6 '6'
  7 '7'
EXECUTE.





*Randomisation one-way ANOVA for age

ONEWAY Age BY Webpage_condition
  /ES=OVERALL
  /STATISTICS DESCRIPTIVES HOMOGENEITY 
  /PLOT MEANS
  /MISSING ANALYSIS
  /CRITERIA=CILEVEL(0.95)
  /POSTHOC=BONFERRONI ALPHA(0.05).

*Randomisation chi-square for gender

CROSSTABS
  /TABLES=Gender BY Webpage_condition
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI 
  /CELLS=COUNT EXPECTED COLUMN 
  /COUNT ROUND CELL.

*Randomisation chi-square for education

CROSSTABS
  /TABLES=Education_combined BY Webpage_condition
  /FORMAT=AVALUE TABLES
  /STATISTICS=CHISQ PHI CTAU 
  /CELLS=COUNT EXPECTED COLUMN 
  /COUNT ROUND CELL.

*Randomisation one-way ANOVA for brand attitude

ONEWAY BrandAttitude_mean BY Webpage_condition
  /ES=OVERALL
  /STATISTICS DESCRIPTIVES HOMOGENEITY 
  /PLOT MEANS
  /MISSING ANALYSIS
  /CRITERIA=CILEVEL(0.95)
  /POSTHOC=BONFERRONI ALPHA(0.05).

*Attention check description

FREQUENCIES VARIABLES=Attention_check
  /STATISTICS=MEAN MEDIAN MODE
  /ORDER=ANALYSIS.

DATASET ACTIVATE DataSet2.
RECODE Self_1 (2=1) (3=2) (4=3) (5=4) (8=5).
EXECUTE.

*Manipulation independent samples t-test for self-benefit

T-TEST GROUPS=SelfOther(0 1)
  /MISSING=ANALYSIS
  /VARIABLES=Self_1
  /ES DISPLAY(TRUE)
  /CRITERIA=CI(.95).

*Manipulation independent samples t-test for other-benefit

T-TEST GROUPS=SelfOther(0 1)
  /MISSING=ANALYSIS
  /VARIABLES=Other_1
  /ES DISPLAY(TRUE)
  /CRITERIA=CI(.95).

*Manipulation independent samples t-test for gain framing

T-TEST GROUPS=GainLoss(0 1)
  /MISSING=ANALYSIS
  /VARIABLES=Gain_1
  /ES DISPLAY(TRUE)
  /CRITERIA=CI(.95).

*Manipulation independent samples t-test for loss framing

T-TEST GROUPS=GainLoss(0 1)
  /MISSING=ANALYSIS
  /VARIABLES=Loss_1
  /ES DISPLAY(TRUE)
  /CRITERIA=CI(.95).


*Two-way ANOVA for hypothesis testing

DATASET ACTIVATE DataSet1.
UNIANOVA PurchaseIntention_mean BY GainLoss SelfOther
  /METHOD=SSTYPE(3)
  /INTERCEPT=INCLUDE
  /POSTHOC=GainLoss(BONFERRONI) 
  /PLOT=PROFILE(GainLoss*SelfOther) TYPE=LINE ERRORBAR=NO MEANREFERENCE=NO YAXIS=AUTO
  /PRINT ETASQ DESCRIPTIVE HOMOGENEITY
  /CRITERIA=ALPHA(.05)
  /DESIGN=GainLoss SelfOther GainLoss*SelfOther.

DATASET ACTIVATE DataSet1.
RECODE Gain_Other (0=1) (1=0).
EXECUTE.

