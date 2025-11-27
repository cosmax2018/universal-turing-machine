'	Simplified UTM (Universal Turing Machine) alias TM interpreter 
'	( "A simplified Universal Turing Machine" p.50 by E.F.Moore of Bell Telephone Laboratories, New Jersey)
'
'				configuration={Q,S1,S2,S3}				, action={X,Q'}
111*R22		'is configuration={Q=1,S1=1,S2=1,S3=0/1}	, action={move Right on T2,Q'=2}
21**R11		'is configuration={Q=2,S1=1,S2=1/0,S3=0/1}	, action={move Right on T1,Q'=1}
110*L23		'is configuration={Q=1,S1=1,S2=0,S3=0/1}	, action={move Left  on T2,Q'=3}
311*R13		'is configuration={Q=3,S1=1,S2=1,S3=0/1}	, action={move Right on T1,Q'=3}
301*L24		'is configuration={Q=2,S1=1,S2=1/0,S3=0/1}	, action={move Left on T2,Q'=4}
101*L24		'is configuration={Q=1,S1=0,S2=1,S3=0/1}	, action={move Left on T2,Q'=4}
401*L24		'is configuration={Q=2,S1=1,S2=1/0,S3=0/1}	, action={move Left on T2,Q'=4}
400*R15		'is configuration={Q=4,S1=0,S2=0,S3=0/1}	, action={move Right on T1,Q'=5}
500*R15		'is configuration={Q=5,S1=0,S2=0,S3=0/1}	, action={move Right on T1,Q'=5}
510*R21		'is configuration={Q=5,S1=1,S2=0,S3=0/1}	, action={move Right on T2,Q'=1}
100*R26		'is configuration={Q=1,S1=0,S2=0,S3=0/1}	, action={move Right on T2,Q'=6}
600*R17		'is configuration={Q=2,S1=1,S2=1/0,S3=0/1}	, action={move Right on T1,Q'=1}
710*038		'is configuration={Q=7,S1=1,S2=0,S3=0/1}	, action={write S'=0 on T3,Q'=8}
700*R19		'is configuration={Q=7,S1=0,S2=0,S3=0/1}	, action={move Right on T1,Q'=9}
910*138		'is configuration={Q=9,S1=1,S2=0,S3=0/1}	, action={write S'=1 on T3,Q'=8}
900*R1A		'is configuration={Q=9,S1=0,S2=0,S3=0/1}	, action={move Right on T1,Q'=A}
A10*L38		'is configuration={Q=A,S1=1,S2=0,S3=0/1}	, action={move Left on T3,Q'=8}
A00*R1B		'is configuration={Q=A,S1=0,S2=0,S3=0/1}	, action={move Right on T1,Q'=B}
B10*R38		'is configuration={Q=A,S1=1,S2=0,S3=0/1}	, action={move Right on T3,Q'=8}
810012D		'is configuration={Q=8,S1=1,S2=0,S3=0}		, action={write S'=1 on T2,Q'=D}
810112C		'is configuration={Q=8,S1=1,S2=0,S3=1}		, action={write S'=1 on T2,Q'=C}
C111R2F		'is configuration={Q=C,S1=1,S2=1,S3=1}		, action={move Right on T2,Q'=F}
F*0*12D		'is configuration={Q=F,S1=0/1,S2=0,S3=0/1}	, action={write S'=1 on T2,Q'=D}
D11*R2E		'is configuration={Q=D,S1=1,S2=1,S3=0/1}	, action={move Right on T2,Q'=E}
E10*R1F		'is configuration={Q=E,S1=1,S2=0,S3=0/1}	, action={move Right on T1,Q'=F}
D01*L24		'is configuration={Q=D,S1=0,S2=1,S3=0/1}	, action={move Left on T2,Q'=4}
