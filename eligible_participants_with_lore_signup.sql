-- Query to find eligible participants with email addresses who have signed up for Lore
-- This query assumes the following table structure:
-- - eligible_participants: Contains participant information including email
-- - lore_signups: Contains signup information for Lore platform
-- - Both tables should have a common identifier (participant_id, user_id, etc.)

SELECT 
    ep.participant_id,
    ep.first_name,
    ep.last_name,
    ep.email,
    ep.eligibility_status,
    ls.signup_date,
    ls.signup_status,
    ls.lore_platform_id
FROM eligible_participants ep
INNER JOIN lore_signups ls ON ep.participant_id = ls.participant_id
WHERE 
    ep.email IS NOT NULL 
    AND ep.email != ''
    AND ep.email LIKE '%@%'  -- Basic email format validation
    AND ep.eligibility_status = 'eligible'  -- Assuming there's an eligibility status field
    AND ls.signup_status = 'completed'  -- Assuming there's a signup status field
ORDER BY ls.signup_date DESC;

-- Alternative query if the tables have different structures:
-- This version assumes a single table with both eligible participant and Lore signup data

/*
SELECT 
    participant_id,
    first_name,
    last_name,
    email,
    eligibility_status,
    lore_signup_date,
    lore_signup_status,
    lore_platform_id
FROM eligible_participants
WHERE 
    email IS NOT NULL 
    AND email != ''
    AND email LIKE '%@%'
    AND eligibility_status = 'eligible'
    AND lore_signup_date IS NOT NULL  -- Indicates they signed up for Lore
    AND lore_signup_status = 'active'
ORDER BY lore_signup_date DESC;
*/

-- Query to get summary statistics:
-- Count of eligible participants with emails who signed up for Lore

/*
SELECT 
    COUNT(*) as total_eligible_with_email_and_lore_signup,
    COUNT(DISTINCT ep.participant_id) as unique_participants,
    MIN(ls.signup_date) as earliest_signup,
    MAX(ls.signup_date) as latest_signup
FROM eligible_participants ep
INNER JOIN lore_signups ls ON ep.participant_id = ls.participant_id
WHERE 
    ep.email IS NOT NULL 
    AND ep.email != ''
    AND ep.email LIKE '%@%'
    AND ep.eligibility_status = 'eligible'
    AND ls.signup_status = 'completed';
*/
