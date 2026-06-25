//go:build sum || all
// +build sum all

package modules

import "sum11-api/modules/sum"

func init() {
	m := sum.NewModule()
	EnabledModules = append(EnabledModules, m)
}
