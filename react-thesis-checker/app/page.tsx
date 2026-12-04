import { AppHeader } from "@/components/app-header"
import { TabNav } from "@/components/tab-nav"
import { HomeTab } from "@/components/home-tab"

export default function Page() {
  return (
    <main className="min-h-screen bg-background">
      <div className="min-h-screen w-full overflow-hidden bg-card">
        <AppHeader />
        <TabNav />
        <div className="bg-background p-6">
          <HomeTab />
        </div>
      </div>
    </main>
  )
}
