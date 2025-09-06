# BASIC STEPS - CRM Automation Project

This document serves as a guide for the first steps of the CRM Automation Project using n8n. It focuses on the initial actions required to set up the foundation for the project as outlined in the CRM-PLAN.md from the CRM-00 reference implementation.

## Step 1: Understand the Project Plan
- **Objective**: Familiarize yourself with the overall project goals and phases.
- **Action**: Review the `CRM-PLAN.md` document located at `/files/projects/N8N/COLOMBIA/CRM-00/CRM-PLAN.md`.
- **Key Points**:
  - Phase 1 focuses on Minimum Viable Technical Basis (API Integration, Flow Optimization, Functional Demo).
  - The immediate goal is to confirm n8n setup and create a basic workflow.

## Step 2: Confirm n8n Setup and Accessibility
- **Objective**: Ensure n8n is installed and running correctly for visual confirmation.
- **Action**:
  1. If not already done, run the setup script to install dependencies:
     ```bash
     chmod +x setup_environment.sh && ./setup_environment.sh
     ```
  2. Start n8n using the provided script:
     ```bash
     chmod +x run_n8n.sh && ./run_n8n.sh
     ```
  3. Access the n8n editor interface at [http://localhost:5678](http://localhost:5678).
  4. Complete the initial user setup (create admin account) if prompted.
- **Validation**: Verify you can log in and see the workflow editor without connection errors. Refer to the troubleshooting section in `README.md` if issues arise.

## Step 3: Create a Simple Test Workflow
- **Objective**: Build a basic workflow to confirm n8n functionality.
- **Action**:
  1. In the n8n editor, click on "Add Workflow" or "New Workflow".
  2. Add a simple trigger node, such as a "Manual Trigger" or "Schedule Trigger" (for testing purposes).
  3. Connect a basic action node, like "Set" or "HTTP Request", to perform a simple task (e.g., setting a value or fetching data from a public API).
  4. Save the workflow with a descriptive name (e.g., "Test Workflow").
  5. Manually trigger the workflow to ensure it executes without errors.
- **Validation**: Check the execution log in n8n to confirm the workflow ran successfully.

## Step 4: Reference CRM-00 Workflows
- **Objective**: Prepare to replicate the initial flow from the CRM-00 project (lead capture to CRM).
- **Action**:
  1. Locate the workflow files in the CRM-00 project at `/files/projects/N8N/COLOMBIA/CRM-00/workflows/`.
  2. Review any documentation or screenshots in CRM-00 related to the first flow (e.g., lead captured → basic validation → CRM).
  3. Import the relevant workflow JSON file into n8n via the editor’s import feature if available, or manually recreate the flow based on documentation.
- **Validation**: Ensure the imported or recreated workflow appears in the n8n editor and can be activated.

## Step 5: Set Up API Credentials
- **Objective**: Prepare for API integrations required in Phase 1 (ChatGPT and HighLevel).
- **Action**:
  1. In the n8n editor, navigate to the "Credentials" section.
  2. Add new credentials for ChatGPT API (requires an OpenAI API key).
  3. Add new credentials for HighLevel CRM (requires API token or access details).
  4. Reference any setup guides in CRM-00 (e.g., `API_SETUP_GUIDE.md`) for specific instructions.
- **Validation**: Test the credentials by using them in a simple workflow node to confirm connectivity (e.g., a basic ChatGPT request).

## Step 6: Test Basic Lead Flow
- **Objective**: Implement and test the simplest version of the lead capture flow.
- **Action**:
  1. Configure a workflow with a trigger for lead capture (e.g., webhook or form submission).
  2. Add a validation step to check for non-empty or invalid data.
  3. Connect to HighLevel CRM to store the lead data using the pre-configured credentials.
  4. Activate the workflow and test with dummy data (e.g., via a manual trigger or test form).
- **Validation**: Confirm the lead data appears in HighLevel CRM after workflow execution.

## Next Steps After Basic Setup
- Document the initial flow with screenshots and steps as outlined in Phase 1 of CRM-PLAN.md.
- Prepare a quick functional demo showing a user request generating an ad with ChatGPT and registering in the CRM.
- Review the full plan in `CRM-PLAN.md` to prepare for Phase 2 (Advanced Automation and Reporting).

## Resources
- **CRM-00 Reference**: `/files/projects/N8N/COLOMBIA/CRM-00/` for workflow files and documentation.
- **Project Changelog**: `CHANGELOG.md` for a record of setup and fixes in BASE-.
- **Troubleshooting**: `README.md` for tips on resolving common issues with n8n connectivity.
