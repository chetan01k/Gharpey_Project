# Workflow System Documentation

## Overview

The workflow system enables automated, multi-step communication processes that can be triggered by events or schedules. Each workflow consists of a series of steps that execute sequentially, with support for conditional branching and state management.

## Workflow Structure

```json
{
  "name": "Workflow Name",
  "description": "Workflow description",
  "trigger_type": "event" | "schedule",
  "trigger_config": {
    // Event conditions or schedule configuration
  },
  "steps": [
    {
      "type": "step_type",
      // Step-specific configuration
    }
  ]
}
```

## Trigger Types

### Event-Based Workflows

Triggered by specific events (e.g., user action, system event).

```json
{
  "trigger_type": "event",
  "trigger_config": {
    "event": "user_registered",
    "conditions": {
      "language": "hindi"
    }
  }
}
```

### Schedule-Based Workflows

Triggered by cron expressions.

```json
{
  "trigger_type": "schedule",
  "trigger_config": {
    "cron": "0 9 * * 1"  // Every Monday at 9 AM
  }
}
```

## Step Types

### 1. Send Message Step

Sends a message to the user using a template.

```json
{
  "type": "send_message",
  "template_id": 1,
  "message_type": "whatsapp_text" | "whatsapp_voice" | "email"
}
```

**Example**:
```json
{
  "type": "send_message",
  "template_id": 5,
  "message_type": "whatsapp_text"
}
```

### 2. Wait Step

Pauses workflow execution until a condition is met.

```json
{
  "type": "wait",
  "condition": "reply_received" | "timeout" | "custom",
  "timeout_seconds": 3600,
  "next_step_on_timeout": 5
}
```

**Example**:
```json
{
  "type": "wait",
  "condition": "reply_received",
  "timeout_seconds": 86400,
  "next_step_on_timeout": 6
}
```

### 3. Condition Step

Branches workflow based on state evaluation.

```json
{
  "type": "condition",
  "condition": {
    "field": "last_intent",
    "operator": "==" | "!=" | ">" | "<" | "in",
    "value": "payment_confirmation"
  },
  "if_true": 3,  // Step index if condition is true
  "if_false": 4  // Step index if condition is false
}
```

**Example**:
```json
{
  "type": "condition",
  "condition": {
    "field": "last_sentiment",
    "operator": "==",
    "value": "negative"
  },
  "if_true": 7,  // Escalate to human
  "if_false": 3   // Continue normal flow
}
```

### 4. Update State Step

Updates workflow instance state.

```json
{
  "type": "update_state",
  "updates": {
    "reminder_sent": true,
    "reminder_count": 1
  }
}
```

**Example**:
```json
{
  "type": "update_state",
  "updates": {
    "payment_confirmed": true,
    "confirmation_date": "2024-01-15"
  }
}
```

## Sample Workflows

### 1. Onboarding Workflow

Welcome new users and collect information.

```json
{
  "name": "User Onboarding",
  "description": "Welcome new users and set preferences",
  "trigger_type": "event",
  "trigger_config": {
    "event": "user_registered"
  },
  "steps": [
    {
      "type": "send_message",
      "template_id": 1,
      "message_type": "whatsapp_text"
    },
    {
      "type": "wait",
      "condition": "reply_received",
      "timeout_seconds": 3600
    },
    {
      "type": "update_state",
      "updates": {
        "onboarding_complete": true
      }
    }
  ]
}
```

### 2. Salary Reminder Workflow

Remind users about salary payments.

```json
{
  "name": "Salary Reminder",
  "description": "Send salary reminders and track confirmations",
  "trigger_type": "schedule",
  "trigger_config": {
    "cron": "0 9 1 * *"  // First day of month at 9 AM
  },
  "steps": [
    {
      "type": "send_message",
      "template_id": 2,
      "message_type": "whatsapp_text"
    },
    {
      "type": "update_state",
      "updates": {
        "reminder_sent": true,
        "reminder_date": "{{current_date}}"
      }
    },
    {
      "type": "wait",
      "condition": "reply_received",
      "timeout_seconds": 172800,  // 2 days
      "next_step_on_timeout": 5
    },
    {
      "type": "condition",
      "condition": {
        "field": "last_intent",
        "operator": "==",
        "value": "payment_confirmation"
      },
      "if_true": 6,  // Mark as confirmed
      "if_false": 5  // Send follow-up
    },
    {
      "type": "send_message",
      "template_id": 3,
      "message_type": "whatsapp_text"
    },
    {
      "type": "update_state",
      "updates": {
        "status": "completed"
      }
    }
  ]
}
```

### 3. UPI Reminder Workflow

Remind users to complete UPI payments.

```json
{
  "name": "UPI Payment Reminder",
  "description": "Remind users about pending UPI payments",
  "trigger_type": "event",
  "trigger_config": {
    "event": "payment_due",
    "conditions": {
      "payment_method": "upi"
    }
  },
  "steps": [
    {
      "type": "send_message",
      "template_id": 4,
      "message_type": "whatsapp_text"
    },
    {
      "type": "wait",
      "condition": "reply_received",
      "timeout_seconds": 86400
    },
    {
      "type": "condition",
      "condition": {
        "field": "last_intent",
        "operator": "==",
        "value": "payment_confirmation"
      },
      "if_true": 4,
      "if_false": 3
    },
    {
      "type": "send_message",
      "template_id": 5,
      "message_type": "whatsapp_voice"
    },
    {
      "type": "update_state",
      "updates": {
        "reminder_complete": true
      }
    }
  ]
}
```

### 4. Document Request Workflow

Request documents from users.

```json
{
  "name": "Document Request",
  "description": "Request and track document submissions",
  "trigger_type": "event",
  "trigger_config": {
    "event": "document_required"
  },
  "steps": [
    {
      "type": "send_message",
      "template_id": 6,
      "message_type": "whatsapp_text"
    },
    {
      "type": "wait",
      "condition": "reply_received",
      "timeout_seconds": 604800  // 7 days
    },
    {
      "type": "condition",
      "condition": {
        "field": "last_intent",
        "operator": "==",
        "value": "document_request"
      },
      "if_true": 4,
      "if_false": 3
    },
    {
      "type": "send_message",
      "template_id": 7,
      "message_type": "email"
    },
    {
      "type": "update_state",
      "updates": {
        "document_requested": true
      }
    }
  ]
}
```

## Workflow State Management

Each workflow instance maintains a state object that can be updated and queried:

```json
{
  "user_id": 123,
  "workflow_id": 1,
  "current_step": 2,
  "state": {
    "reminder_sent": true,
    "reminder_count": 1,
    "last_reply": "Yes, I paid",
    "last_intent": "payment_confirmation",
    "last_sentiment": "positive"
  },
  "status": "active"
}
```

State can be:
- Updated by `update_state` steps
- Queried by `condition` steps
- Used in template rendering (future feature)

## Best Practices

1. **Keep workflows simple**: Break complex workflows into smaller ones
2. **Set timeouts**: Always set timeouts for wait steps
3. **Handle errors**: Include error handling steps
4. **Test thoroughly**: Test workflows with sample data
5. **Monitor execution**: Track workflow instance status
6. **Document workflows**: Add clear descriptions

## Workflow Execution Flow

```
1. Trigger Event/Schedule
   ↓
2. Create WorkflowInstance
   ↓
3. Execute Step 0
   ↓
4. Update State
   ↓
5. Move to Next Step
   ↓
6. Repeat until complete
   ↓
7. Mark as Completed/Failed
```

## Error Handling

Workflows handle errors by:
- Catching exceptions at step level
- Marking instance as "failed"
- Logging error details
- Allowing manual intervention

## Future Enhancements

1. **Parallel Steps**: Execute multiple steps simultaneously
2. **Sub-workflows**: Call other workflows as steps
3. **External API Calls**: Integrate with external services
4. **Data Transformations**: Transform data between steps
5. **Visual Workflow Builder**: Drag-and-drop workflow designer

