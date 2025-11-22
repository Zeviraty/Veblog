module vandoc
import os

pub fn get_pandoc() !string {
	return os.find_abs_path_of_executable("pandoc") or {
		os.find_abs_path_of_executable("pandoc.exe") or {
			error("Pandoc not installed or not in path.")
		}
	}
}

pub fn convert(from string, to string, file string, flags ...ArgFlag) ! {
	mut command := "${get_pandoc() or { eprintln(err.msg()); return } } ${file} -f ${from} -t ${to} "
	for flag in flags {
		command += "--${flag.flag.name} ${if flag.has_arg {flag.arg+' ' } else {''} }"
	}
	os.execute_or_exit(command)
}
