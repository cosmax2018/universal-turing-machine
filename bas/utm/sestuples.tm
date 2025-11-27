
'										Simplified UTM (Universal Turing Machine) alias TM interpreter 
'					( "A simplified Universal Turing Machine" p.50 by E.F.Moore of Bell Telephone Laboratories, New Jersey)

'operating with sestuples using 15 states {1,2,3,4,5,6,7,8,9,A,B,C,D,E,F} and 3 tapes T1,T2,T3
'the alphabet of the symbols read/written on tape is {0,1}

'The key property of Turing machines and all other equivalent models of computations is universality: there
'exists a Turing machine, TM, capable of simulating any other Turing machine. This machine is referred to as
'Universal Turing machines UTM. Thus a Universal Turing Machine can be thought of as a Turing machine
'interpreter, written in the language of Turing machines.

'This capability of self-referencing is the source of the versatility of Turing machines and other models of
'computation. Thus an UTM can simulate an arbitrary Turing machine on arbitrary input. The universal machine
'achieves this by reading both the description of the machine to be simulated and the input from its own tape.

'in this case, we have 26 sestuples in the form of {Q,S1,S2,S3,X,Q'} :

'	the sestuples are in the form of {Q,S1,S2,S3}, that is the configuration and {X,Q'} that is the action
'	with X = M ( M = {L1,L2,L3,R1,R2,R3} ) that is move L,R on the right tape 1,2,3
'	or X = S' that is ,no move, erase the symbol present in that position and write, there, a new symbol S'={0,1} 
'	on tape T1,T2 or T3 :
'						01,02,03 stays for..have to write 0 in the tape 1,2,3
'						11,12,13 stays for..have to write 1 in the tape 1,2,3
'	the symbol * stays for when reading the symbol S1,S2 or S3 from tape T1,T2 or T3 accept 0 or 1 indifferently
'	R1,L1 are to move right,left on tape T1
'	R2,L2 are to move right,left on tape T2
'	R3,L3 are to move right,left on tape T3

'convention about this UTM implementation:	OR you move Left,Right and do not write anything
'											OR you erase the current symbol on tape and write another in the same place and do not move
'											(you cannot move and write a symbol togheter)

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

