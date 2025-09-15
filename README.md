# Eligible Participant Analysis

This repository contains SQL queries and analysis tools for working with eligible participant data and Lore platform signups.

## SQL Query: Eligible Participants with Lore Signup

The main query file `eligible_participants_with_lore_signup.sql` contains queries to identify eligible participants who have email addresses and have signed up for the Lore platform.

### Query Purpose
- Find all eligible participants with valid email addresses
- Identify which of those participants have signed up for Lore
- Provide detailed information about their signup status

### Assumed Database Structure

The queries assume the following table structure:

#### Table: `eligible_participants`
- `participant_id` (Primary Key)
- `first_name`
- `last_name` 
- `email`
- `eligibility_status`

#### Table: `lore_signups`
- `participant_id` (Foreign Key)
- `signup_date`
- `signup_status`
- `lore_platform_id`

### Query Variations

1. **Main Query**: Joins eligible_participants with lore_signups tables
2. **Alternative Query**: Assumes single table structure with both participant and signup data
3. **Summary Statistics**: Provides counts and date ranges for analysis

### Usage Instructions

1. Review the table structure in your database
2. Modify the table and column names to match your actual schema
3. Adjust the WHERE conditions based on your specific eligibility criteria
4. Run the query to get the results

### Customization Notes

- Update table names to match your database schema
- Modify column names as needed
- Adjust eligibility criteria in the WHERE clause
- Add additional filters based on your requirements

### Example Results

The query will return:
- Participant identification information
- Email addresses
- Eligibility status
- Lore signup details
- Signup dates and status

Results are ordered by signup date (most recent first).
