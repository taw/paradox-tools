require_relative "test_helper"

class DefinesLuaParserTest < Minitest::Test
  def test_parse
    sample_lua = <<~EOF
    NDefines = {
      NGame = {
        START_DATE = "1444.11.11",
        END_DATE = "1821.1.2",
        MAX_RANDOM_NEW_WORLD = "1492.1.1",

        GREAT_POWER_FRENZY_START = "1700.1.1",	-- Latest date for the start of the Great Power Frenzy (struggle).
        GREAT_POWER_FRENZY_WARMUP_MONTHS = 600,	-- How many months does it take for the Great Power Frenzy to reach full potency after starting.
        GREAT_POWER_FRENZY_QUICKSTART = 0,		-- Can the Great Power Frenzy start early due to one alliance block becoming too powerful?

        AGE_USHER_IN_TIME = 120,				-- how many months progress for a new age needs.

        MAX_COLONIAL_NATIONS = 75,				-- Max is 100
        MAX_CLIENT_STATES = 100,				-- Max is 100 -- TODO: Lower this to 75 after 1.18 (used to start at K75 for some reason)
      },

      NDiplomacy = {

        RIVAL_TRUST_EQUILIBRIUM = 30,
        NORMAL_TRUST_EQUILIBRIUM = 50,
        SUBJECT_TRUST_EQUILIBRIUM = 70,
        MIN_MONTHLY_COST_FOR_INFLUENCE_NATION = 5,
        ESTATE_DISLIKE_ALLIANCE_ON_VC = -0.1,
        HEGEMONY_LOST_DAYS = 7300,
      },
      }
    EOF

    assert_equal({
      "NDefines" => {
        "NGame" => {
          "START_DATE" => "1444.11.11",
          "END_DATE" => "1821.1.2",
          "MAX_RANDOM_NEW_WORLD" => "1492.1.1",
          "GREAT_POWER_FRENZY_START" => "1700.1.1",
          "GREAT_POWER_FRENZY_WARMUP_MONTHS" => 600,
          "GREAT_POWER_FRENZY_QUICKSTART" => 0,
          "AGE_USHER_IN_TIME" => 120,
          "MAX_COLONIAL_NATIONS" => 75,
          "MAX_CLIENT_STATES" => 100
        },
        "NDiplomacy" => {
          "RIVAL_TRUST_EQUILIBRIUM" => 30,
          "NORMAL_TRUST_EQUILIBRIUM" => 50,
          "SUBJECT_TRUST_EQUILIBRIUM" => 70,
          "MIN_MONTHLY_COST_FOR_INFLUENCE_NATION" => 5,
          "ESTATE_DISLIKE_ALLIANCE_ON_VC" => -0.1,
          "HEGEMONY_LOST_DAYS" => 7300
        },
      }
    }, DefinesLuaParser.parse(sample_lua))
  end
end
