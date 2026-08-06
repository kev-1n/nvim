-- Plugins base sin configuración propia.
return {

    -- plenary: librería de utilidades Lua que usan telescope, neotest, etc.
    -- También provee :PlenaryTestFile / :PlenaryBustedFile (<leader>tf / <leader>lt).
    {
        "nvim-lua/plenary.nvim",
        name = "plenary"
    },

    -- cellular-automaton: animaciones sobre el buffer (<leader>ca → make it rain).
    "eandrju/cellular-automaton.nvim",
}
