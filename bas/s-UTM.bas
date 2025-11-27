's-UTM.bas (simplified Universal Turing Machine)
'15-STATE UNIVERSAL TURING MACHINE

'	Simplified UTM (Universal Turing Machine) alias TM interpreter 
'	( "A simplified Universal Turing Machine" p.50 by E.F.Moore of Bell Telephone Laboratories, New Jersey)

'operating with sestuples using 15 states {1,2,3,4,5,6,7,8,9,A,B,C,D,E,F} and 3 tapes T1,T2,T3
'the alphabet of the symbols read/written on tape is {0,1}
'T1 is the tape on which resides the emulated TM's quadruples
'T2 is the input tape of the emulated TM
'T3 is the output tape of the emulated TM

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

' ATTENZIONE PERCHE' LAVORA SU QUADRUPLE e NON su quintuple!!!!  <<<<------------------------

' ex:
' s-UTM.exe  \tm\example.tm  \tapes\example.tape

#include once "file.bi"
#include once "string.bi"

const _COMMENT_				= "'"
const _ANY_					= "*"
const _GO_LEFT_				= -1
const _GO_RIGHT_			= +1
const _256_bytes_			= 255
const _1k_bytes_			= 1024
const _4k_bytes_			= 4096
'
dim shared as string*1 STATES(1 to 15)	= {"1","2","3","4","5","6","7","8","9","A","B","C","D","E","F"}		' UTM is operating with sestuples using 15 states
dim shared as string*1 S(0 to 1) 		= {"0","1"}															' the alphabet of the symbols read/written on tape is {0,1}
dim shared as string*1 M(0 to 1)		= {"L","R"}															' the head movements left/right
dim shared as string*2 DOMOVE(1 to 6)	= {"L1","L2","L3","R1","R2","R3"}									' perform a tape move {L,R} on tape {1,2,3}
dim shared as string*2 DOWRITE(1 to 6)	= {"01","02","03","11","12","13"}									' perform a tape write {0,1} on tape {1,2,3}
'
dim as string FILE_NAME__TM		 : FILE_NAME__TM	  = CurDir & command$(1) ' le quadruple che governano la TM da emulare
dim as string FILE_NAME__TM_TAPE : FILE_NAME__TM_TAPE = CurDir & command$(2) ' il nastro da dare in input alla TM da emulare
'
' le sestuple cablate nella UTM
dim as string SESTUPLES(1 to 26) =  {"111*R22", _
									 "21**R11", _
									 "110*L23", _
									 "311*R13", _
									 "301*L24", _
									 "101*L24", _
									 "401*L24", _
									 "400*R15", _
									 "500*R15", _
									 "510*R21", _
									 "100*R26", _
									 "600*R17", _
									 "710*038", _
									 "700*R19", _
									 "910*138", _
									 "900*R1A", _
									 "A10*L38", _
									 "A00*R1B", _
									 "B10*R38", _
									 "810012D", _
									 "810112C", _
									 "C111R2F", _
									 "F*0*12D", _
									 "D11*R2E", _
									 "E10*R1F", _
									 "D01*L24" }
								
dim as string*1 Q = S(1)						' UTM internal status
'
dim as string T1 = string$(_1k_bytes_,S(0))		' il nastro a loop (da 1kbytes) T1 su cui risiedono le quadruple della TM da emulare
dim as string T2 = string$(_4k_bytes_,S(0))		' il nastro "infinito" (da 4kbytes) T2 su cui stanno le configurazioni/stati (q,s) della TM  (più e lungo e più passi di programma riesce a eseguire)
dim as string T3 = string$(_256_bytes_,S(0))	' il nastro "infinito" T3 su cui sta l'input passato alla TM e il risultato del calcolo effettuato dalla TM (output)
'
dim as integer pT1, pT2, pT3 					' position on tape T1:emulated TM description, T2:emulated TM status & configuration, T3:emulated TM input tape
'
enum tSestuple
	_Q_ = 1
	_S1_= 2
	_S2_= 3
	_S3_= 4
	_X_ = 5
	_QQ_= 7
end enum
enum tMove
	_L1_ = 1
	_L2_
	_L3_
	_R1_
	_R2_
	_R3_
end enum
enum tWrite
	_01_ = 1
	_02_
	_03_
	_11_
	_12_
	_13_
end enum
'
dim as integer pass 						' pass of the program

public function ReadTape(t as string, i as integer) as string
	'read a tape at position i
	return mid$(t,i,1)
end function
public sub		WriteTape(byref t as string, i as integer, v as string)
	'write a character or a sequence of character on to tape at position i
	mid(t,i,1) = v
end sub
public sub		PrintUTMSestuples(s() as string)
	'prints the sestuples of the Universal Turing Machine (UTM)
	'the ones that act as a TM quadruples interpreter
	for i as integer = 1 to 26
		print "sestupla(";i;")=";mid$(s(i),_Q_ ,1); _
							     mid$(s(i),_S1_,1); _
								 mid$(s(i),_S2_,1); _
								 mid$(s(i),_S3_,1); _
								 mid$(s(i),_X_ ,2); _
								 mid$(s(i),_QQ_,1)
	next i
end sub
public function	LoadTMInputTape(fname as string, byref t as string) as integer
	' load the TM input tape to memory
	dim as string _line
	if FileExists(fname) then
		if FileLen(fname) > 0 then
			open fname for input as #1
				while not eof(1)
					line input #1, _line
					if _line <> "" and instr(left$(_line,1),_COMMENT_) = 0 then
						' tape can be at maximum 255 in length
						for i as integer = 1 to 255
							WriteTape(t,i,mid$(_line,i,1))
						next i
						exit while	' legge solo una riga
					end if
				wend
			close #1
		else
			return FALSE
		end if
	else
		return FALSE
	end if
	return TRUE
end function
public sub      EncodeConfiguration(byref t as string, Qi as string, Sj as string, byref i as integer)
	'encode on tape the configuration as {0,1}
	dim as integer a,b
	if Sj = S(0) then
		a = i : b = 3*valint("&H" & Qi) + 1
		for j as integer = a to a+b-1	'3i+1   1's
			WriteTape(t,j,S(1))
		next j
	elseif Sj = S(1) then
		a = i : b = 3*valint("&H" & Qi) + 2
		for j as integer = a to a+b-1	'3i+2   1's
			WriteTape(t,j,S(1))
		next j
	end if
	i = a+b
end sub
public sub		EncodeAction(byref t as string, X as string, Ql as string, byref i as integer)
	'encode on tape the action as {0,1}
	dim as integer a,b
	if X = S(0) then WriteTape(t,i,string(1,S(0))) : i += 1
	if X = S(1) then WriteTape(t,i,string(2,S(0))) : i += 2
	if X = M(0) then WriteTape(t,i,string(3,S(0))) : i += 3
	if X = M(1) then WriteTape(t,i,string(4,S(0))) : i += 4
	'
	a = i : b = 3*valint("&H" & Ql)
	for j as integer = a to a+b-1
		WriteTape(t,j,S(1))
	next j
	'
	i = a+b
end sub
public sub		EncodeSeparator(byref t as string, byref i as integer)
	'separation
	WriteTape(t,i,S(0))
	i += 1
end sub
public sub		EncodeQuadruple(byref t as string, Qi as string, Sj as string, X as string, Ql as string, byref i as integer)
	'translate the TM quadruples into 0 and 1 (encoding) on the tape
	EncodeConfiguration(t,Qi,Sj,i)	'encode the determinant/configuration {Qi,Sj}
	EncodeAction(t,X,Ql,i)			'encode the action {X,Q'}
	EncodeSeparator(t,i)
end sub
public function	LoadQuadruples(fname as string, byref t as string) as integer
	' load the UTM sestuple (the rules) from file to T1 and the configuration to T2
	dim as string _line
	dim as integer i=1,n=1
	dim as string*1 Qi,Sj,X,Ql	' the quadruple
	'
	if FileExists(fname) then
		if FileLen(fname) > 0 then
			open fname for input as #1
				while not eof(1)
					line input #1, _line
					if _line <> "" and instr(left$(_line,8),_COMMENT_) = 0 then
						'
						' configuration (IF)
						Qi = mid$(left$(_line,4),1,1) ' if the machine internal state Q is..
						Sj = mid$(left$(_line,4),2,1) ' if the state S1 on tape T2 is..
						' action (THEN)
						X = mid$(left$(_line,4),3,1)  ' then move Left or Right on tape T2
						Ql = mid$(left$(_line,4),4,1) ' then assume this new state Q'
						'
						print "quadruple(";n;") = ";Qi;Sj;X;Ql
						'
						'translate the TM quadruples into 0 and 1 (encoding)
						EncodeQuadruple(t,Qi,Sj,X,Ql,i)
						n += 1
						'
					end if
				wend
			close #1
		else
			return 0
		end if
	else
		return 0
	end if
	print n-1;" ";
	return n-1
end function
public sub		EncodeTMConfiguration(byref t as string, Q as string, S as string)
	'encode the initial status of the TM (the emulated machine)
	dim as integer i = 1
	EncodeConfiguration(t,Q,S,i)
	EncodeSeparator(t,i)
end sub
public sub		DoAction(sestuple as string, _
						 byref Q as string, _
						 byref T2 as string, byref T3 as string, _
					     byref pT1 as integer, byref pT2 as integer, byref pT3 as integer)
	' perform the action {X,Q'} required by the UTM 
	dim ACTION as string*2 = mid$(sestuple,_X_,2)
	
	Q = mid$(sestuple,_QQ_,1)	' new UTM status
	
	' check if it's a move
	if ACTION = DOMOVE(_L1_) then pT1 += _GO_LEFT_	: exit sub ' exit if a move was done (move or write)
	if ACTION = DOMOVE(_L2_) then pT2 += _GO_LEFT_ 	: exit sub
	if ACTION = DOMOVE(_L3_) then pT3 += _GO_LEFT_ 	: exit sub
	if ACTION = DOMOVE(_R1_) then pT1 += _GO_RIGHT_	: exit sub
	if ACTION = DOMOVE(_R2_) then pT2 += _GO_RIGHT_	: exit sub
	if ACTION = DOMOVE(_R3_) then pT3 += _GO_RIGHT_	: exit sub
	
	' check if it's a write
	if ACTION = DOWRITE(_01_) then print "UTM error! T1 is read only" : exit sub 'not permitted! you cannot change the TM description..
	if ACTION = DOWRITE(_02_) then WriteTape(T2,pT2,S(0)) : exit sub
	if ACTION = DOWRITE(_03_) then WriteTape(T3,pT3,S(0)) : exit sub
	if ACTION = DOWRITE(_11_) then print "UTM error! T1 is read only" : exit sub 'not permitted! you cannot change the TM description..
	if ACTION = DOWRITE(_12_) then WriteTape(T2,pT2,S(1)) : exit sub
	if ACTION = DOWRITE(_13_) then WriteTape(T3,pT3,S(1)) : exit sub
end sub
public function	RunUTM(sestuple() as string, _
					   byref Q as string, _
					   T1 as string, byref T2 as string, byref T3 as string, _
					   byref pT1 as integer, byref pT2 as integer, byref pT3 as integer) as boolean
	' symbols on tapes
	if pT1 = _1k_bytes_ then pT1 = 1 		' rende circolare il nastro T1
	dim as string*1 S1 = ReadTape(T1,pT1)	' circular tape
	dim as string*1 S2 = ReadTape(T2,pT2)	' infinite tape
	dim as string*1	S3 = ReadTape(T3,pT3)	' infinite tape
	'
	' for each UTM sestuples..
	for i as integer = 1 to 26
		' check if the actual UTM status fits the configuration {Q,S1,S2,S3} of any of the 26 sestuples
		if (mid$(sestuple(i),_Q_ ,1)  = Q) and _
		  ((mid$(sestuple(i),_S1_,1) = _ANY_) or (mid$(sestuple(i),_S1_,1) = S1)) and _
		  ((mid$(sestuple(i),_S2_,1) = _ANY_) or (mid$(sestuple(i),_S2_,1) = S2)) and _
		  ((mid$(sestuple(i),_S3_,1) = _ANY_) or (mid$(sestuple(i),_S3_,1) = S3)) then
			'
			DoAction(sestuple(i),Q,T2,T3,pT1,pT2,pT3)
			return TRUE
			'
		end if
	next i
	return FALSE
end function

' ----- main

randomize timer

print : print : print : print : print : print : print

' stampa le sestuple caricate in memoria
print "cablated UTM sestuples loaded."
'PrintUTMSestuples(SESTUPLES())
'
' carico le quadruple della TM sul nastro T1
if LoadQuadruples(FILE_NAME__TM, T1) > 0 then
	print "TM quadruples (encoded) on T1 loaded. " ': print "T1:";T1
	'
	if LoadTMInputTape(FILE_NAME__TM_TAPE, T3) then
		print:print "TM input tape T3 loaded. " ': print "T3:";T3 : print
		'
		pT1 = 1 : pT2 = 1 : pT3 = 1 : pass = 0 : Q = S(1)
		'
		'encode on T2 the initial configuration {Q,S} of the emulated TM 
		EncodeTMConfiguration(T2,S(1),mid$(T3,pT3,1))
		'
		do
			'run UTM
			pass += 1 
			if inkey$ = " " then 
				print "step: ";pass
				print "T1:";T1 : print : print "T2:";T2 : print : print "T3:";T3
			end if
			'
			if UCase(inkey$) = "Q" then exit do
			'
		loop until not RunUTM(SESTUPLES(),Q,T1,T2,T3,pT1,pT2,pT3)
		'
		print : print "TM terminates after ";pass-1;" steps"
		print : print "pT1,pT2,pT3:        ";pT1,pT2,pT3
		print : print "Q,S1,S2,S3:         ";Q;mid$(T1,(pT1 mod 256)+1,1);mid$(T2,pT2,1);mid$(T3,pT3,1)
		print : print "T1:";T1 : print : print "T2:";T2 : print : print "T3:";T3 
		'
	else
		print "Errore! non c'e' un nastro di ingresso per la TM! ...controlla il file ": print FILE_NAME__TM_TAPE
	end if
else
	print "Errore! non ci sono quadruple per la TM! ...controlla il file ": print FILE_NAME__TM
end if

end 0