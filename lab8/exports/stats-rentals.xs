// Aggregate rental statistics
query "stats/rentals" verb=GET {
  api_group = "lab8-goncharevich-api"

  input {
  }

  stack {
    db.query rentals {
      return = {type: "count"}
    } as $total

    db.query rentals {
      where = $db.rentals.status == "active"
      return = {type: "count"}
    } as $active

    db.query rentals {
      where = $db.rentals.status == "completed"
      return = {type: "count"}
    } as $completed

    db.query bikes {
      where = $db.bikes.is_available == true
      return = {type: "count"}
    } as $available_bikes
  }

  response = {total: $total, active: $active, completed: $completed, available_bikes: $available_bikes}
}
