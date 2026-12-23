let bonus_rows = [
  { name: "Traditions 1", cost: 2.0 },
  { name: "Traditions 2", cost: 2.0 },
  { name: "Idea 1", cost: 2.0 },
  { name: "Idea 2", cost: 1.8 },
  { name: "Idea 3", cost: 1.6 },
  { name: "Idea 4", cost: 1.4 },
  { name: "Idea 5", cost: 1.2 },
  { name: "Idea 6", cost: 1.0 },
  { name: "Idea 7", cost: 1.0 },
  { name: "Ambitions", cost: 1.0 },
];

function App(props) {
  return {
    bonus_rows,
    selections: bonus_rows.map(() => ({
      selected_bonus: null,
      selected_level: null,
    })),
    $template: '#app-template'
  }
}

function Totals(props) {
  return {
    ...props,
    get total_cost() {
      return this.selections.reduce((total, selection, index) => {
        if (!selection.selected_bonus || !selection.selected_level) return total

        let bonus = window.DATA[selection.selected_bonus]
        let level = bonus.levels[selection.selected_level - 1]
        if (!level) return total

        return total + level.cost * this.bonus_rows[index].cost
      }, 0)
    },
    get totals() {
      let totals = { ADM: 0, DIP: 0, MIL: 0 }

      this.selections.forEach((selection) => {
        if (!selection.selected_bonus || !selection.selected_level) return

        let bonus = window.DATA[selection.selected_bonus]
        totals[bonus.category] += Number(selection.selected_level)
      })

      return totals
    },
    $template: '#totals-template'
  }
}

function BonusSelect(props) {
  return {
    ...props,
    bonuses: window.DATA,
    $template: '#bonus-select-template'
  }
}

function LevelSelect(props) {
  return {
    ...props,
    $template: '#level-select-template'
  }
}

PetiteVue.createApp({App}).mount('#app')
