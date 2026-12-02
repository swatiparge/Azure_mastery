targetScope = 'subscription'

@description('Monthly budget in your billing currency')
param amount int = 1500

@description('Must be the 1st of a month')
param startDate string = '2026-12-01T00:00:00Z'
param endDate string = '2036-12-30T00:00:00Z'

param contactEmails array

var thresholds = [50, 90, 100]

resource budget 'Microsoft.Consumption/budgets@2021-10-01' = {
  name: 'budget-learning'
  properties: {
    category: 'Cost'
    amount: amount
    timeGrain: 'Monthly'
    timePeriod: {
      startDate: startDate
      endDate: endDate
    }
    notifications: {
      actual50: {
        enabled: true
        operator: 'GreaterThanOrEqualTo'
        threshold: thresholds[0]
        thresholdType: 'Actual'
        contactEmails: contactEmails
      }
      actual90: {
        enabled: true
        operator: 'GreaterThanOrEqualTo'
        threshold: thresholds[1]
        thresholdType: 'Actual'
        contactEmails: contactEmails
      }
      forecast100: {
        enabled: true
        operator: 'GreaterThanOrEqualTo'
        threshold: thresholds[2]
        thresholdType: 'Forecasted'
        contactEmails: contactEmails
      }
    }
  }
}

output budgetId string = budget.id
