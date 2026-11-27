// Port of 1_Appendix.tex — code examples.

#import "../01_Document_administration/f_CodeLanguageSpecifications.typ": code-listing

= Code Examples <ch:code_examples>

== AMPL
#code-listing(caption: [Code example for AMPL], ```ampl
reset;	# all blue words are keywords in this language
		# they are defined in the file 01_Document_administration/f_CodeLanguageSpecifications.typ

model simulation.mod;
data simulation.dat;
include initial.dat;
option ipoptoptions "halt_on_ampl_error yes";

let e0_param := 4;

solve;
```) <code:ampl_example>

== Matlab
#code-listing(caption: [Code example for Matlab], ```matlab
clc
clear
close all

e0_param = 4;

j=0;
for i=1:e0_params % this loop is incredibly smart
	if 1==2
		j=j+1;
	else
		j=j-1;
	end
end
```) <code:matlab_example>
