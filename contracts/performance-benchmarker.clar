(define-data-var benchmark-admin principal tx-sender)
(define-data-var farm-counter uint u0)

(define-map farm-data-collection
  { farm-id: uint }
  {
    farm-name: (string-ascii 100),
    operator: principal,
    acreage: uint,
    crop-type: (string-ascii 50),
    annual-revenue: uint,
    data-year: uint
  }
)

(define-map peer-comparisons
  { comparison-id: uint }
  {
    farm-id: uint,
    peer-farm-count: uint,
    revenue-per-acre-farm: uint,
    revenue-per-acre-peer-avg: uint,
    percentile-rank: uint
  }
)

(define-map kpi-tracking
  { kpi-id: uint }
  {
    farm-id: uint,
    crop-yield-per-acre: uint,
    production-cost-per-unit: uint,
    labor-efficiency: uint,
    equipment-utilization: uint
  }
)

(define-map improvement-recommendations
  { recommendation-id: uint }
  {
    farm-id: uint,
    recommendation-area: (string-ascii 100),
    potential-improvement-pct: uint,
    implementation-cost: uint,
    priority-level: uint
  }
)

(define-public (submit-farm-data (name (string-ascii 100)) (operator principal) (acres uint) (crop (string-ascii 50)) (revenue uint) (year uint))
  (let
    ((farm-id (var-get farm-counter)))
    (map-set farm-data-collection
      { farm-id: farm-id }
      {
        farm-name: name,
        operator: operator,
        acreage: acres,
        crop-type: crop,
        annual-revenue: revenue,
        data-year: year
      }
    )
    (var-set farm-counter (+ farm-id u1))
    (ok farm-id)
  )
)

(define-public (record-peer-comparison (farm-id uint) (peer-count uint) (farm-rev-per-acre uint) (peer-avg uint) (percentile uint))
  (let
    ((comparison-id (var-get farm-counter)))
    (map-set peer-comparisons
      { comparison-id: comparison-id }
      {
        farm-id: farm-id,
        peer-farm-count: peer-count,
        revenue-per-acre-farm: farm-rev-per-acre,
        revenue-per-acre-peer-avg: peer-avg,
        percentile-rank: percentile
      }
    )
    (var-set farm-counter (+ comparison-id u1))
    (ok comparison-id)
  )
)

(define-public (track-kpis (farm-id uint) (yield-per-acre uint) (cost-per-unit uint) (labor-eff uint) (equipment-util uint))
  (let
    ((kpi-id (var-get farm-counter)))
    (map-set kpi-tracking
      { kpi-id: kpi-id }
      {
        farm-id: farm-id,
        crop-yield-per-acre: yield-per-acre,
        production-cost-per-unit: cost-per-unit,
        labor-efficiency: labor-eff,
        equipment-utilization: equipment-util
      }
    )
    (var-set farm-counter (+ kpi-id u1))
    (ok kpi-id)
  )
)

(define-public (generate-recommendation (farm-id uint) (area (string-ascii 100)) (improvement-pct uint) (cost uint) (priority uint))
  (let
    ((recommendation-id (var-get farm-counter)))
    (map-set improvement-recommendations
      { recommendation-id: recommendation-id }
      {
        farm-id: farm-id,
        recommendation-area: area,
        potential-improvement-pct: improvement-pct,
        implementation-cost: cost,
        priority-level: priority
      }
    )
    (var-set farm-counter (+ recommendation-id u1))
    (ok recommendation-id)
  )
)

(define-read-only (get-farm-data (farm-id uint))
  (map-get? farm-data-collection { farm-id: farm-id })
)

(define-read-only (get-peer-comparison (comparison-id uint))
  (map-get? peer-comparisons { comparison-id: comparison-id })
)

(define-read-only (get-kpis (kpi-id uint))
  (map-get? kpi-tracking { kpi-id: kpi-id })
)

(define-read-only (get-recommendation (recommendation-id uint))
  (map-get? improvement-recommendations { recommendation-id: recommendation-id })
)

