// +-------------+---------------------------+-----------------------------+----------------------------------+
// | Keyword     | Outside contract?         | Inside same contract?       | Child contract (inheritance)?    |
// +-------------+---------------------------+-----------------------------+----------------------------------+
// | external    | Yes                       | Only via this.f() (rare)    | No (not directly)                |
// | internal    | No                        | Yes                         | Yes                              |
// | public      | Yes                       | Yes                         | Yes                              |
// | private     | No                        | Yes                         | No                               |
// +-------------+---------------------------+-----------------------------+----------------------------------+
//
// Variables: public | private | internal only (external NOT allowed on variables)
// Default state variable visibility = internal