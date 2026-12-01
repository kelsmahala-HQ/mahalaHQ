-- Look at every payout on the most recently closed quarter, per kid. Read-only: changes nothing.
-- Run it in the Supabase SQL editor and send me (or screenshot) the result.
select
  m.display_name as kid,
  p.label as quarter,
  p.closed_at,
  a.taken_on,
  a.kind,
  a.description,
  a.dollars,
  a.held,
  a.forfeited,
  a.paid_at
from grade_awards a
join grade_plans p on p.id = a.plan_id
join household_members m on m.id = p.member_id
where p.status = 'closed'
  and p.closed_at = (select max(closed_at) from grade_plans where status = 'closed' and member_id = p.member_id)
order by m.display_name, a.taken_on nulls last, a.created_at;
