-- Bailee was still grounded when her quarter closed, so everything she hadn't been paid is gone.
-- Run once in the Supabase SQL editor. It only touches her most recently closed quarter and only
-- pay that hasn't been marked paid.
update grade_awards
set forfeited = true
where paid_at is null
  and forfeited = false
  and plan_id = (
    select p.id
    from grade_plans p
    join household_members m on m.id = p.member_id
    where m.display_name ilike 'Bailee%'
      and p.status = 'closed'
    order by p.closed_at desc
    limit 1
  );
