using System.Web;
using System.Web.Optimization;

namespace StackOverflow
{
    public class BundleConfig
    {
        // For more information on bundling, visit https://go.microsoft.com/fwlink/?LinkId=301862
        public static void RegisterBundles(BundleCollection bundles)
        {
            bundles.Add(new Bundle("~/bundles/bootstrap").Include(
                      "~/Scripts/bootstrap.bundle.js"));

            bundles.Add(new StyleBundle("~/Content/css").Include(
                      "~/Content/bootstrap.css",
                      "~/Content/site.css").Include(
                      "~/Content/Styles.css").Include(
                      "~/Content/bootstrap-icons.css"));

            BundleTable.EnableOptimizations = true;
        }
    }
}
