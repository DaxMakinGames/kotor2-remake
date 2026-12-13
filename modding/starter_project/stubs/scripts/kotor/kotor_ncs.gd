# A stub of the game's scripts/kotor/kotor_ncs.gd, for code completion (tools/make_mod_kit.py). Not the game's code.
class_name KotorNcs
extends RefCounted
const OP_CPDOWNSP := 0x01
const OP_RSADD := 0x02
const OP_CPTOPSP := 0x03
const OP_CONST := 0x04
const OP_ACTION := 0x05
const OP_LOGAND := 0x06
const OP_LOGOR := 0x07
const OP_INCOR := 0x08
const OP_EXCOR := 0x09
const OP_BOOLAND := 0x0A
const OP_EQUAL := 0x0B
const OP_NEQUAL := 0x0C
const OP_GEQ := 0x0D
const OP_GT := 0x0E
const OP_LT := 0x0F
const OP_LEQ := 0x10
const OP_SHLEFT := 0x11
const OP_SHRIGHT := 0x12
const OP_USHRIGHT := 0x13
const OP_ADD := 0x14
const OP_SUB := 0x15
const OP_MUL := 0x16
const OP_DIV := 0x17
const OP_MOD := 0x18
const OP_NEG := 0x19
const OP_COMP := 0x1A
const OP_MOVSP := 0x1B
const OP_JMP := 0x1D
const OP_JSR := 0x1E
const OP_JZ := 0x1F
const OP_RETN := 0x20
const OP_DESTRUCT := 0x21
const OP_NOT := 0x22
const OP_DECSP := 0x23
const OP_INCSP := 0x24
const OP_JNZ := 0x25
const OP_CPDOWNBP := 0x26
const OP_CPTOPBP := 0x27
const OP_DECBP := 0x28
const OP_INCBP := 0x29
const OP_SAVEBP := 0x2A
const OP_RESTOREBP := 0x2B
const OP_STORE_STATE := 0x2C
const OP_NOP := 0x2D
const Q_INT := 0x03
const Q_FLOAT := 0x04
const Q_STRING := 0x05
const Q_OBJECT := 0x06
const Q_EFFECT := 0x10
const Q_EVENT := 0x11
const Q_LOCATION := 0x12
const Q_TALENT := 0x13
const Q_II := 0x20
const Q_FF := 0x21
const Q_OO := 0x22
const Q_SS := 0x23
const Q_TT := 0x24
const Q_IF := 0x25
const Q_FI := 0x26
const Q_VV := 0x3A
const Q_VF := 0x3B
const Q_FV := 0x3C
const HEADER_SIZE := 13
var script_name
var error
var op
var qual
var a
var b
var c
var offsets
var constants
static func load_file(path: String, label := "") -> KotorNcs:
	return null
func decode(data: PackedByteArray) -> void:
	pass
