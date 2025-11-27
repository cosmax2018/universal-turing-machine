
# init_lib.py e' un modulo per consentire la visibilità delle routines scritte da me che stanno nella dir python/ in dropbox.

def add_path_to_lib(library):
	import os
	import sys
	dir_home = 'C:/Users/Massimiliano/Dropbox/miei-programmi-7/python/'				# la mia libreria di routines python (a casa)
	dir_work = 'C:/Users/massimiliano.cosmell/Dropbox/miei-programmi-7/python/'		# la mia libreria di routines python (a lavoro)
	if os.path.exists(dir_home):
		sys.path.append(dir_home + library)
	elif os.path.exists(dir_work):
		sys.path.append(dir_work + library)
	else:
		print("Errore: non trovo la dir python/")
	