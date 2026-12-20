export function FlagUkraine({ className }: { className?: string }) {
  return (
    <svg
      xmlns="http://www.w3.org/2000/svg"
      viewBox="0 0 3 2"
      width="24"
      height="16"
      fill="none"
      className={className}
      aria-hidden="true"
    >
      <rect width="3" height="1" fill="#0057B7" stroke="#FFFFFF" strokeWidth="0.04" />
      <rect y="1" width="3" height="1" fill="#FFD500" stroke="#FFFFFF" strokeWidth="0.04" />
    </svg>
  )
}

export function FlagUnitedKingdom({ className }: { className?: string }) {
  return (
    <svg
      xmlns="http://www.w3.org/2000/svg"
      viewBox="0 0 3 2"
      width="24"
      height="16"
      fill="none"
      className={className}
      aria-hidden="true"
    >
      <rect width="3" height="2" fill="#012169" stroke="#FFFFFF" strokeWidth="0.04" />
      <rect x="1.35" width="0.3" height="2" fill="#FFFFFF" />
      <rect y="0.85" width="3" height="0.3" fill="#FFFFFF" />
      <rect x="1.43" width="0.14" height="2" fill="#CE1126" />
      <rect y="0.93" width="3" height="0.14" fill="#CE1126" />
      <path
        fill="#FFFFFF"
        d="M-0.09 0.13 2.91 2.13 3.09 1.87 0.09 -0.13z M0.09 2.13 3.09 0.13 2.91 -0.13 -0.09 1.87z"
      />
      <path
        fill="#CE1126"
        d="M-0.03 0.05 2.97 2.05 3.03 1.95 0.03 -0.05z M0.03 2.05 3.03 0.05 2.97 -0.05 -0.03 1.95z"
      />
    </svg>
  )
}
