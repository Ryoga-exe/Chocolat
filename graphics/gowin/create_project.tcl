set script_dir [file dirname [file normalize [info script]]]
set project_dir [file normalize [file join $script_dir ".."]]

set gowin_dir [file join $project_dir "gowin"]
set filelist  [file join $project_dir "graphics.f"]

set cst [file join $project_dir "constraints" "tangnano9k.cst"]
set sdc [file join $project_dir "constraints" "tangnano9k.sdc"]

file mkdir $gowin_dir

create_project \
    -name graphics \
    -dir $gowin_dir \
    -pn GW1NR-LV9QN88PC6/I5 \
    -device_version C \
    -force

set fp [open $filelist r]
while {[gets $fp line] != -1} {
    set line [string trim $line]
    # skip blank or comment line
    if {$line eq "" || [string index $line 0] eq "#"} {
        continue
    }
    # add file to project
    add_file $line
}
close $fp

add_file $cst
add_file $sdc

set_option -verilog_std sysv2017
set_option -top_module Top
set_option -output_base_name graphics

run close
