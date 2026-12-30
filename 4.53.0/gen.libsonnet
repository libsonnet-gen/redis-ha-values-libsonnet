{
  announceServices: {
    // Make the per-pod announce Services headless (`clusterIP: None`) so announce names resolve straight to pod IPs instead of going through kube-proxy. Switching an existing release requires deleting the announce Services first, as `clusterIP` is immutable.
    //
    // Default: `false`
    withHeadless(headless): { announceServices+: { headless: headless } },
  },
  configmap: {
    // Custom labels for the redis configmap
    withLabels(labels): { configmap+: { labels: labels } },
    // Custom labels for the redis configmap
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { configmap+: { labels+: labels } },
  },
  configmapTest: {
    // Image for redis-ha-configmap-test hook
    image: {
      // Repository of the configmap shellcheck test image.
      //
      // Default: `"koalaman/shellcheck"`
      withRepository(repository): { configmapTest+: { image+: { repository: repository } } },
      // Tag of the configmap shellcheck test image.
      //
      // Default: `"v0.11.0"`
      withTag(tag): { configmapTest+: { image+: { tag: tag } } },
    },
    // Image for redis-ha-configmap-test hook
    withImage(image): { configmapTest+: { image: image } },
    // Image for redis-ha-configmap-test hook
    //
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { configmapTest+: { image+: image } },
    // Resources for the ConfigMap test pod
    withResources(resources): { configmapTest+: { resources: resources } },
    // Resources for the ConfigMap test pod
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { configmapTest+: { resources+: resources } },
  },
  // Security context to be added to the Redis containers.
  containerSecurityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seccompProfile: {
      // Default: `"RuntimeDefault"`
      withType(type): { containerSecurityContext+: { seccompProfile+: { type: type } } },
    },
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { containerSecurityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { containerSecurityContext+: { capabilities+: capabilities } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `1000`
    withRunAsUser(runAsUser): { containerSecurityContext+: { runAsUser: runAsUser } },
    withSeccompProfile(seccompProfile): { containerSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { containerSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  exporter: {
    livenessProbe: {
      httpGet: {
        // Exporter liveness probe httpGet path
        //
        // Default: `"/metrics"`
        withPath(path): { exporter+: { livenessProbe+: { httpGet+: { path: path } } } },
        // Exporter liveness probe httpGet port
        //
        // Default: `9121`
        withPort(port): { exporter+: { livenessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { exporter+: { livenessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { exporter+: { livenessProbe+: { httpGet+: httpGet } } },
      // Initial delay in seconds for liveness probe of exporter
      //
      // Default: `15`
      withInitialDelaySeconds(initialDelaySeconds): { exporter+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period in seconds after which liveness probe will be repeated
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { exporter+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Timeout seconds for liveness probe of exporter
      //
      // Default: `3`
      withTimeoutSeconds(timeoutSeconds): { exporter+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    readinessProbe: {
      httpGet: {
        // Exporter readiness probe httpGet path
        //
        // Default: `"/metrics"`
        withPath(path): { exporter+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Exporter readiness probe httpGet port
        //
        // Default: `9121`
        withPort(port): { exporter+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { exporter+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { exporter+: { readinessProbe+: { httpGet+: httpGet } } },
      // Initial delay in seconds for readiness probe of exporter
      //
      // Default: `15`
      withInitialDelaySeconds(initialDelaySeconds): { exporter+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period in seconds after which readiness probe will be repeated
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { exporter+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readiness probe of exporter
      //
      // Default: `2`
      withSuccessThreshold(successThreshold): { exporter+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readiness probe of exporter
      //
      // Default: `3`
      withTimeoutSeconds(timeoutSeconds): { exporter+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { exporter+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { exporter+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Disable API Check on ServiceMonitor
      //
      // Default: `false`
      withDisableAPICheck(disableAPICheck): { exporter+: { serviceMonitor+: { disableAPICheck: disableAPICheck } } },
      // When set true then use a ServiceMonitor to configure scraping
      //
      // Default: `false`
      withEnabled(enabled): { exporter+: { serviceMonitor+: { enabled: enabled } } },
      // Set additional properties for the ServiceMonitor endpoints such as relabeling, scrapeTimeout, tlsConfig, and more.
      withEndpointAdditionalProperties(endpointAdditionalProperties): { exporter+: { serviceMonitor+: { endpointAdditionalProperties: endpointAdditionalProperties } } },
      // Set additional properties for the ServiceMonitor endpoints such as relabeling, scrapeTimeout, tlsConfig, and more.
      //
      // **Note:** This function merges passed data with existing values
      withEndpointAdditionalPropertiesMixin(endpointAdditionalProperties): { exporter+: { serviceMonitor+: { endpointAdditionalProperties+: endpointAdditionalProperties } } },
      // Set how frequently Prometheus should scrape (default is 30s)
      //
      // Default: `""`
      withInterval(interval): { exporter+: { serviceMonitor+: { interval: interval } } },
      // Set labels for the ServiceMonitor, use this to define your scrape label for Prometheus Operator
      withLabels(labels): { exporter+: { serviceMonitor+: { labels: labels } } },
      // Set labels for the ServiceMonitor, use this to define your scrape label for Prometheus Operator
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { exporter+: { serviceMonitor+: { labels+: labels } } },
      withMetricRelabelings(metricRelabelings): { exporter+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { exporter+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Set the namespace the ServiceMonitor should be deployed (default: `.Release.Namespace`)
      //
      // Default: `""`
      withNamespace(namespace): { exporter+: { serviceMonitor+: { namespace: namespace } } },
      withRelabelings(relabelings): { exporter+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { exporter+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Set path to redis-exporter telemtery-path (default is /metrics)
      //
      // Default: `""`
      withTelemetryPath(telemetryPath): { exporter+: { serviceMonitor+: { telemetryPath: telemetryPath } } },
      // Set timeout for scrape (default is 10s)
      //
      // Default: `""`
      withTimeout(timeout): { exporter+: { serviceMonitor+: { timeout: timeout } } },
    },
    // Address/Host for Redis instance. Exists to circumvent issues with IPv6 dns resolution that occurs on certain environments
    //
    // Default: `"localhost"`
    withAddress(address): { exporter+: { address: address } },
    // If `true`, the prometheus exporter sidecar is enabled
    //
    // Default: `false`
    withEnabled(enabled): { exporter+: { enabled: enabled } },
    // Additional args for redis exporter
    withExtraArgs(extraArgs): { exporter+: { extraArgs: extraArgs } },
    // Additional args for redis exporter
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { exporter+: { extraArgs+: extraArgs } },
    // Exporter image
    //
    // Default: `"quay.io/oliver006/redis_exporter"`
    withImage(image): { exporter+: { image: image } },
    withLivenessProbe(livenessProbe): { exporter+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { exporter+: { livenessProbe+: livenessProbe } },
    // Exporter port
    //
    // Default: `9121`
    withPort(port): { exporter+: { port: port } },
    // Exporter port name
    //
    // Default: `"exporter-port"`
    withPortName(portName): { exporter+: { portName: portName } },
    // Exporter image pullPolicy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { exporter+: { pullPolicy: pullPolicy } },
    withReadinessProbe(readinessProbe): { exporter+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { exporter+: { readinessProbe+: readinessProbe } },
    // cpu/memory resource limits/requests
    withResources(resources): { exporter+: { resources: resources } },
    // cpu/memory resource limits/requests
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { exporter+: { resources+: resources } },
    // Exporter scrape path
    //
    // Default: `"/metrics"`
    withScrapePath(scrapePath): { exporter+: { scrapePath: scrapePath } },
    // A custom custom Lua script that will be mounted to exporter for collection of custom metrics. Creates a ConfigMap and sets env var `REDIS_EXPORTER_SCRIPT`.
    //
    // Default: `""`
    withScript(script): { exporter+: { script: script } },
    withServiceMonitor(serviceMonitor): { exporter+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { exporter+: { serviceMonitor+: serviceMonitor } },
    // Exporter image tag
    //
    // Default: `"v1.86.0"`
    withTag(tag): { exporter+: { tag: tag } },
  },
  global: {
    // Openshift compatibility options
    compatibility: {
      openshift: {
        // Default: `"auto"`
        withAdaptSecurityContext(adaptSecurityContext): { global+: { compatibility+: { openshift+: { adaptSecurityContext: adaptSecurityContext } } } },
      },
      withOpenshift(openshift): { global+: { compatibility+: { openshift: openshift } } },
      // **Note:** This function merges passed data with existing values
      withOpenshiftMixin(openshift): { global+: { compatibility+: { openshift+: openshift } } },
    },
    // Openshift compatibility options
    withCompatibility(compatibility): { global+: { compatibility: compatibility } },
    // Openshift compatibility options
    //
    // **Note:** This function merges passed data with existing values
    withCompatibilityMixin(compatibility): { global+: { compatibility+: compatibility } },
    // Default priority class for all components
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { global+: { priorityClassName: priorityClassName } },
  },
  haproxy: {
    // Security context to be added to the HAProxy containers.
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { haproxy+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { haproxy+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { haproxy+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { haproxy+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { haproxy+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { haproxy+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { haproxy+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { haproxy+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      withSeccompProfile(seccompProfile): { haproxy+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { haproxy+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    // Deployment strategy for the haproxy deployment
    deploymentStrategy: {
      // Default: `"RollingUpdate"`
      withType(type): { haproxy+: { deploymentStrategy+: { type: type } } },
    },
    iPv6: {
      // Enable HAProxy parameters to bind and consume IPv6 addresses. Enabled by default.
      //
      // Default: `true`
      withEnabled(enabled): { haproxy+: { IPv6+: { enabled: enabled } } },
    },
    image: {
      // HAProxy Image PullPolicy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { haproxy+: { image+: { pullPolicy: pullPolicy } } },
      // HAProxy Image Repository
      //
      // Default: `"public.ecr.aws/docker/library/haproxy"`
      withRepository(repository): { haproxy+: { image+: { repository: repository } } },
      // HAProxy Image Tag
      //
      // Default: `"3.5.0-alpine"`
      withTag(tag): { haproxy+: { image+: { tag: tag } } },
    },
    init: {
      // Extra init resources
      withResources(resources): { haproxy+: { init+: { resources: resources } } },
      // Extra init resources
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { haproxy+: { init+: { resources+: resources } } },
    },
    // Transforms each element using the function f.
    mapAdditionalPorts(f): { haproxy+: { additionalPorts: std.map(f, super.additionalPorts) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { haproxy+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    metrics: {
      serviceMonitor: {
        // Disable API Check on ServiceMonitor
        //
        // Default: `false`
        withDisableAPICheck(disableAPICheck): { haproxy+: { metrics+: { serviceMonitor+: { disableAPICheck: disableAPICheck } } } },
        // When set true then use a ServiceMonitor to configure scraping
        //
        // Default: `false`
        withEnabled(enabled): { haproxy+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        // Set additional properties for the ServiceMonitor endpoints such as relabeling, scrapeTimeout, tlsConfig, and more.
        withEndpointAdditionalProperties(endpointAdditionalProperties): { haproxy+: { metrics+: { serviceMonitor+: { endpointAdditionalProperties: endpointAdditionalProperties } } } },
        // Set additional properties for the ServiceMonitor endpoints such as relabeling, scrapeTimeout, tlsConfig, and more.
        //
        // **Note:** This function merges passed data with existing values
        withEndpointAdditionalPropertiesMixin(endpointAdditionalProperties): { haproxy+: { metrics+: { serviceMonitor+: { endpointAdditionalProperties+: endpointAdditionalProperties } } } },
        // Set how frequently Prometheus should scrape (default is 30s)
        //
        // Default: `""`
        withInterval(interval): { haproxy+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        // Set labels for the ServiceMonitor, use this to define your scrape label for Prometheus Operator
        withLabels(labels): { haproxy+: { metrics+: { serviceMonitor+: { labels: labels } } } },
        // Set labels for the ServiceMonitor, use this to define your scrape label for Prometheus Operator
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { haproxy+: { metrics+: { serviceMonitor+: { labels+: labels } } } },
        // Set the namespace the ServiceMonitor should be deployed (default: `.Release.Namespace`)
        //
        // Default: `""`
        withNamespace(namespace): { haproxy+: { metrics+: { serviceMonitor+: { namespace: namespace } } } },
        // Set path to redis-exporter telemtery-path (default is /metrics)
        //
        // Default: `""`
        withTelemetryPath(telemetryPath): { haproxy+: { metrics+: { serviceMonitor+: { telemetryPath: telemetryPath } } } },
        // Set timeout for scrape (default is 10s)
        //
        // Default: `""`
        withTimeout(timeout): { haproxy+: { metrics+: { serviceMonitor+: { timeout: timeout } } } },
      },
      // HAProxy enable prometheus metric scraping
      //
      // Default: `false`
      withEnabled(enabled): { haproxy+: { metrics+: { enabled: enabled } } },
      // HAProxy prometheus metrics scraping port
      //
      // Default: `9101`
      withPort(port): { haproxy+: { metrics+: { port: port } } },
      // HAProxy metrics scraping port name
      //
      // Default: `"http-exporter-port"`
      withPortName(portName): { haproxy+: { metrics+: { portName: portName } } },
      // HAProxy prometheus metrics scraping path
      //
      // Default: `"/metrics"`
      withScrapePath(scrapePath): { haproxy+: { metrics+: { scrapePath: scrapePath } } },
      withServiceMonitor(serviceMonitor): { haproxy+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { haproxy+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    networkPolicy: {
      // Transforms each element using the function f.
      mapEgressRules(f): { haproxy+: { networkPolicy+: { egressRules: std.map(f, super.egressRules) } } },
      // Transforms each element using the function f.
      mapIngressRules(f): { haproxy+: { networkPolicy+: { ingressRules: std.map(f, super.ingressRules) } } },
      // Annotations for Haproxy NetworkPolicy
      withAnnotations(annotations): { haproxy+: { networkPolicy+: { annotations: annotations } } },
      // Annotations for Haproxy NetworkPolicy
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { haproxy+: { networkPolicy+: { annotations+: annotations } } },
      // user can define egress rules too, uses the same structure as ingressRules
      withEgressRules(egressRules): { haproxy+: { networkPolicy+: { egressRules: if std.isArray(v=egressRules) then egressRules else [egressRules] } } },
      // user can define egress rules too, uses the same structure as ingressRules
      //
      // **Note:** This function appends passed data to existing values
      withEgressRulesMixin(egressRules): { haproxy+: { networkPolicy+: { egressRules+: if std.isArray(v=egressRules) then egressRules else [egressRules] } } },
      // whether NetworkPolicy for Haproxy should be created
      //
      // Default: `false`
      withEnabled(enabled): { haproxy+: { networkPolicy+: { enabled: enabled } } },
      // user defined ingress rules that Haproxy should permit into. uses the format defined in https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/#label-selectors
      withIngressRules(ingressRules): { haproxy+: { networkPolicy+: { ingressRules: if std.isArray(v=ingressRules) then ingressRules else [ingressRules] } } },
      // user defined ingress rules that Haproxy should permit into. uses the format defined in https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/#label-selectors
      //
      // **Note:** This function appends passed data to existing values
      withIngressRulesMixin(ingressRules): { haproxy+: { networkPolicy+: { ingressRules+: if std.isArray(v=ingressRules) then ingressRules else [ingressRules] } } },
      // Labels for Haproxy NetworkPolicy
      withLabels(labels): { haproxy+: { networkPolicy+: { labels: labels } } },
      // Labels for Haproxy NetworkPolicy
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { haproxy+: { networkPolicy+: { labels+: labels } } },
    },
    // Enable read-only redis-slaves
    readOnly: {
      // Enable if you want a dedicated port in haproxy for redis-slaves
      //
      // Default: `false`
      withEnabled(enabled): { haproxy+: { readOnly+: { enabled: enabled } } },
      // Port for the read-only redis-slaves
      //
      // Default: `6380`
      withPort(port): { haproxy+: { readOnly+: { port: port } } },
    },
    resolvers: {
      // Cluster DNS domain; `server` names become fully qualified because HAProxy does not apply search domains at runtime
      //
      // Default: `"cluster.local"`
      withClusterDomain(clusterDomain): { haproxy+: { resolvers+: { clusterDomain: clusterDomain } } },
      // Emit a `resolvers` section (nameservers read from the pod's resolv.conf) and use it on the `server` lines
      //
      // Default: `false`
      withEnabled(enabled): { haproxy+: { resolvers+: { enabled: enabled } } },
      // How long a valid DNS answer is kept before re-resolving
      //
      // Default: `"10s"`
      withHoldValid(holdValid): { haproxy+: { resolvers+: { holdValid: holdValid } } },
      // Address family preferred when a name returns both A and AAAA records (`ipv4` or `ipv6`)
      //
      // Default: `"ipv4"`
      withPreferFamily(preferFamily): { haproxy+: { resolvers+: { preferFamily: preferFamily } } },
    },
    // Security context to be added to the HAProxy deployment.
    securityContext: {
      // Default: `99`
      withFsGroup(fsGroup): { haproxy+: { securityContext+: { fsGroup: fsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { haproxy+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `99`
      withRunAsUser(runAsUser): { haproxy+: { securityContext+: { runAsUser: runAsUser } } },
    },
    service: {
      // Transforms each element using the function f.
      mapIpFamilies(f): { haproxy+: { service+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { haproxy+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      // HAProxy service annotations
      withAnnotations(annotations): { haproxy+: { service+: { annotations: annotations } } },
      // HAProxy service clusterIP. Set to "None" to create a headless service.
      //
      // Default: `""`
      withClusterIP(clusterIP): { haproxy+: { service+: { clusterIP: clusterIP } } },
      // HAProxy external IPs
      withExternalIPs(externalIPs): { haproxy+: { service+: { externalIPs: externalIPs } } },
      // HAProxy external IPs
      //
      // **Note:** This function merges passed data with existing values
      withExternalIPsMixin(externalIPs): { haproxy+: { service+: { externalIPs+: externalIPs } } },
      // (string) HAProxy service externalTrafficPolicy value (haproxy.service.type must be LoadBalancer)
      withExternalTrafficPolicy(externalTrafficPolicy): { haproxy+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // HAProxy service IP families (e.g. ["IPv4", "IPv6"] for dual-stack)
      withIpFamilies(ipFamilies): { haproxy+: { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // HAProxy service IP families (e.g. ["IPv4", "IPv6"] for dual-stack)
      //
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { haproxy+: { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // HAProxy service IP family policy for dual-stack clusters
      //
      // Default: `""`
      withIpFamilyPolicy(ipFamilyPolicy): { haproxy+: { service+: { ipFamilyPolicy: ipFamilyPolicy } } },
      // HAProxy service labels
      withLabels(labels): { haproxy+: { service+: { labels: labels } } },
      // HAProxy service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { haproxy+: { service+: { labels+: labels } } },
      // HAProxy service loadbalancer IP
      withLoadBalancerIP(loadBalancerIP): { haproxy+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // List of CIDR's allowed to connect to LoadBalancer
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { haproxy+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // List of CIDR's allowed to connect to LoadBalancer
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { haproxy+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // (int) HAProxy service nodePort value (haproxy.service.type must be NodePort)
      withNodePort(nodePort): { haproxy+: { service+: { nodePort: nodePort } } },
      // HAProxy service type "ClusterIP", "LoadBalancer" or "NodePort"
      //
      // Default: `"ClusterIP"`
      withType(type): { haproxy+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Default: `true`
      withAutomountToken(automountToken): { haproxy+: { serviceAccount+: { automountToken: automountToken } } },
      // Specifies whether a ServiceAccount should be created
      //
      // Default: `true`
      withCreate(create): { haproxy+: { serviceAccount+: { create: create } } },
    },
    tests: {
      // Pod resources for the tests against HAProxy.
      withResources(resources): { haproxy+: { tests+: { resources: resources } } },
      // Pod resources for the tests against HAProxy.
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { haproxy+: { tests+: { resources+: resources } } },
    },
    timeout: {
      // haproxy.cfg `timeout check` setting
      //
      // Default: `"2s"`
      withCheck(check): { haproxy+: { timeout+: { check: check } } },
      // haproxy.cfg `timeout client` setting
      //
      // Default: `"330s"`
      withClient(client): { haproxy+: { timeout+: { client: client } } },
      // haproxy.cfg `timeout connect` setting
      //
      // Default: `"4s"`
      withConnect(connect): { haproxy+: { timeout+: { connect: connect } } },
      // haproxy.cfg `timeout queue` setting, applies once `backendMaxConn` is reached. Unset uses `timeout connect`.
      //
      // Default: `""`
      withQueue(queue): { haproxy+: { timeout+: { queue: queue } } },
      // haproxy.cfg `timeout server` setting
      //
      // Default: `"330s"`
      withServer(server): { haproxy+: { timeout+: { server: server } } },
      // haproxy.cfg `timeout tunnel` setting
      //
      // Default: `"1h"`
      withTunnel(tunnel): { haproxy+: { timeout+: { tunnel: tunnel } } },
    },
    // Enable TLS termination on HAproxy, This will create a volume mount
    tls: {
      // Path to mount the secret that contains the certificates. haproxy
      //
      // Default: `"/tmp/"`
      withCertMountPath(certMountPath): { haproxy+: { tls+: { certMountPath: certMountPath } } },
      // If "true" this will enable TLS termination on haproxy
      //
      // Default: `false`
      withEnabled(enabled): { haproxy+: { tls+: { enabled: enabled } } },
      // Key file name
      withKeyName(keyName): { haproxy+: { tls+: { keyName: keyName } } },
      // Secret containing the .pem file Supports templates like "{{ .Release.Name }}-haproxy-tls"
      //
      // Default: `""`
      withSecretName(secretName): { haproxy+: { tls+: { secretName: secretName } } },
    },
    // Additional affinities to add to the haproxy pods.
    withAdditionalAffinities(additionalAffinities): { haproxy+: { additionalAffinities: additionalAffinities } },
    // Additional affinities to add to the haproxy pods.
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalAffinitiesMixin(additionalAffinities): { haproxy+: { additionalAffinities+: additionalAffinities } },
    // Additional ports to expose on HAProxy service and deployment Each port should have a name, containerPort, and optionally servicePort (defaults to containerPort)
    withAdditionalPorts(additionalPorts): { haproxy+: { additionalPorts: if std.isArray(v=additionalPorts) then additionalPorts else [additionalPorts] } },
    // Additional ports to expose on HAProxy service and deployment Each port should have a name, containerPort, and optionally servicePort (defaults to containerPort)
    //
    // **Note:** This function appends passed data to existing values
    withAdditionalPortsMixin(additionalPorts): { haproxy+: { additionalPorts+: if std.isArray(v=additionalPorts) then additionalPorts else [additionalPorts] } },
    // Override all other affinity settings for the haproxy pods with a string.
    //
    // Default: `""`
    withAffinity(affinity): { haproxy+: { affinity: affinity } },
    // HAProxy template annotations
    withAnnotations(annotations): { haproxy+: { annotations: annotations } },
    // HAProxy template annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { haproxy+: { annotations+: annotations } },
    // Max concurrent connections HAProxy opens to each Redis server (`maxconn` on the backend `server` lines). Empty means unlimited. Keep it below `redis.config.maxclients` minus the connections used by Sentinel, replication, probes, health checks and the exporter.
    //
    // Default: `""`
    withBackendMaxConn(backendMaxConn): { haproxy+: { backendMaxConn: backendMaxConn } },
    // haproxy.cfg `check fall` setting
    //
    // Default: `1`
    withCheckFall(checkFall): { haproxy+: { checkFall: checkFall } },
    // haproxy.cfg `check inter` setting
    //
    // Default: `"1s"`
    withCheckInterval(checkInterval): { haproxy+: { checkInterval: checkInterval } },
    // Modify HAProxy deployment container port
    //
    // Default: `6379`
    withContainerPort(containerPort): { haproxy+: { containerPort: containerPort } },
    // Security context to be added to the HAProxy containers.
    withContainerSecurityContext(containerSecurityContext): { haproxy+: { containerSecurityContext: containerSecurityContext } },
    // Security context to be added to the HAProxy containers.
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { haproxy+: { containerSecurityContext+: containerSecurityContext } },
    // (string) Allows for custom config-haproxy.cfg file to be applied. If this is used then default config will be overwriten
    withCustomConfig(customConfig): { haproxy+: { customConfig: customConfig } },
    // HAProxy deployment annotations
    withDeploymentAnnotations(deploymentAnnotations): { haproxy+: { deploymentAnnotations: deploymentAnnotations } },
    // HAProxy deployment annotations
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { haproxy+: { deploymentAnnotations+: deploymentAnnotations } },
    // Deployment strategy for the haproxy deployment
    withDeploymentStrategy(deploymentStrategy): { haproxy+: { deploymentStrategy: deploymentStrategy } },
    // Deployment strategy for the haproxy deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentStrategyMixin(deploymentStrategy): { haproxy+: { deploymentStrategy+: deploymentStrategy } },
    // Configuration of `emptyDir`
    withEmptyDir(emptyDir): { haproxy+: { emptyDir: emptyDir } },
    // Configuration of `emptyDir`
    //
    // **Note:** This function merges passed data with existing values
    withEmptyDirMixin(emptyDir): { haproxy+: { emptyDir+: emptyDir } },
    // Enabled HAProxy LoadBalancing/Proxy
    //
    // Default: `false`
    withEnabled(enabled): { haproxy+: { enabled: enabled } },
    // (string) Allows to place any additional configuration section to add to the default config-haproxy.cfg
    withExtraConfig(extraConfig): { haproxy+: { extraConfig: extraConfig } },
    // (string) Inserted verbatim before `defaults REDIS`; must include its own `global` line. Ignored when `haproxy.customConfig` is set.
    withGlobalConfig(globalConfig): { haproxy+: { globalConfig: globalConfig } },
    // Whether the haproxy pods should be forced to run on separate nodes.
    //
    // Default: `true`
    withHardAntiAffinity(hardAntiAffinity): { haproxy+: { hardAntiAffinity: hardAntiAffinity } },
    withIPv6(iPv6): { haproxy+: { IPv6: iPv6 } },
    // **Note:** This function merges passed data with existing values
    withIPv6Mixin(iPv6): { haproxy+: { IPv6+: iPv6 } },
    withImage(image): { haproxy+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { haproxy+: { image+: image } },
    // Reference to one or more secrets to be used when pulling images ref: https://kubernetes.io/docs/tasks/configure-pod-container/pull-image-private-registry/
    withImagePullSecrets(imagePullSecrets): { haproxy+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Reference to one or more secrets to be used when pulling images ref: https://kubernetes.io/docs/tasks/configure-pod-container/pull-image-private-registry/
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { haproxy+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    withInit(init): { haproxy+: { init: init } },
    // **Note:** This function merges passed data with existing values
    withInitMixin(init): { haproxy+: { init+: init } },
    // Custom labels for the haproxy pod
    withLabels(labels): { haproxy+: { labels: labels } },
    // Custom labels for the haproxy pod
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { haproxy+: { labels+: labels } },
    // Container lifecycle hooks. Ref: https://kubernetes.io/docs/concepts/containers/container-lifecycle-hooks/
    withLifecycle(lifecycle): { haproxy+: { lifecycle: lifecycle } },
    // Container lifecycle hooks. Ref: https://kubernetes.io/docs/concepts/containers/container-lifecycle-hooks/
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { haproxy+: { lifecycle+: lifecycle } },
    withMetrics(metrics): { haproxy+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { haproxy+: { metrics+: metrics } },
    withNetworkPolicy(networkPolicy): { haproxy+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { haproxy+: { networkPolicy+: networkPolicy } },
    // Node labels for haproxy pod assignment. Falls back to the top-level `nodeSelector` when empty.
    withNodeSelector(nodeSelector): { haproxy+: { nodeSelector: nodeSelector } },
    // Node labels for haproxy pod assignment. Falls back to the top-level `nodeSelector` when empty.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { haproxy+: { nodeSelector+: nodeSelector } },
    // Annotations to be added to the HAProxy deployment pods
    withPodAnnotations(podAnnotations): { haproxy+: { podAnnotations: podAnnotations } },
    // Annotations to be added to the HAProxy deployment pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { haproxy+: { podAnnotations+: podAnnotations } },
    // Pod Disruption Budget ref: https://kubernetes.io/docs/tasks/run-application/configure-pdb/
    withPodDisruptionBudget(podDisruptionBudget): { haproxy+: { podDisruptionBudget: podDisruptionBudget } },
    // Pod Disruption Budget ref: https://kubernetes.io/docs/tasks/run-application/configure-pdb/
    //
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { haproxy+: { podDisruptionBudget+: podDisruptionBudget } },
    // Kubernetes priorityClass name for the haproxy pod
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { haproxy+: { priorityClassName: priorityClassName } },
    // Enable read-only redis-slaves
    withReadOnly(readOnly): { haproxy+: { readOnly: readOnly } },
    // Enable read-only redis-slaves
    //
    // **Note:** This function merges passed data with existing values
    withReadOnlyMixin(readOnly): { haproxy+: { readOnly+: readOnly } },
    // Number of HAProxy instances
    //
    // Default: `3`
    withReplicas(replicas): { haproxy+: { replicas: replicas } },
    withResolvers(resolvers): { haproxy+: { resolvers: resolvers } },
    // **Note:** This function merges passed data with existing values
    withResolversMixin(resolvers): { haproxy+: { resolvers+: resolvers } },
    // HAProxy resources
    withResources(resources): { haproxy+: { resources: resources } },
    // HAProxy resources
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { haproxy+: { resources+: resources } },
    // Security context to be added to the HAProxy deployment.
    withSecurityContext(securityContext): { haproxy+: { securityContext: securityContext } },
    // Security context to be added to the HAProxy deployment.
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { haproxy+: { securityContext+: securityContext } },
    withService(service): { haproxy+: { service: service } },
    withServiceAccount(serviceAccount): { haproxy+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { haproxy+: { serviceAccount+: serviceAccount } },
    // HAProxy serviceAccountName
    //
    // Default: `"redis-sa"`
    withServiceAccountName(serviceAccountName): { haproxy+: { serviceAccountName: serviceAccountName } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { haproxy+: { service+: service } },
    // Modify HAProxy service port
    //
    // Default: `6379`
    withServicePort(servicePort): { haproxy+: { servicePort: servicePort } },
    // HAProxy sticky load balancing to Redis nodes. Helps with connections shutdown.
    //
    // Default: `false`
    withStickyBalancing(stickyBalancing): { haproxy+: { stickyBalancing: stickyBalancing } },
    withTests(tests): { haproxy+: { tests: tests } },
    // **Note:** This function merges passed data with existing values
    withTestsMixin(tests): { haproxy+: { tests+: tests } },
    withTimeout(timeout): { haproxy+: { timeout: timeout } },
    // **Note:** This function merges passed data with existing values
    withTimeoutMixin(timeout): { haproxy+: { timeout+: timeout } },
    // Enable TLS termination on HAproxy, This will create a volume mount
    withTls(tls): { haproxy+: { tls: tls } },
    // Enable TLS termination on HAproxy, This will create a volume mount
    //
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { haproxy+: { tls+: tls } },
  },
  hostPath: {
    // if chown is true, an init-container with root permissions is launched to change the owner of the hostPath folder to the user defined in the security context
    //
    // Default: `true`
    withChown(chown): { hostPath+: { chown: chown } },
    // Use this path on the host for data storage. path is evaluated as template so placeholders are replaced
    //
    // Default: `""`
    withPath(path): { hostPath+: { path: path } },
  },
  // Image information for Redis HA ref: http://kubernetes.io/docs/user-guide/compute-resources/  Redis-compatible images such as valkey/valkey also work; see "Running Valkey" in the README.
  image: {
    // Redis image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Redis image repository
    //
    // Default: `"public.ecr.aws/docker/library/redis"`
    withRepository(repository): { image+: { repository: repository } },
    // Redis image tag
    //
    // Default: `"8.12.2-alpine"`
    withTag(tag): { image+: { tag: tag } },
  },
  init: {
    // Extra init resources
    withResources(resources): { init+: { resources: resources } },
    // Extra init resources
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { init+: { resources+: resources } },
  },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms each element using the function f.
  mapExtraInitContainers(f): { extraInitContainers: std.map(f, super.extraInitContainers) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapIpFamilies(f): { ipFamilies: std.map(f, super.ipFamilies) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  networkPolicy: {
    // Helpers to construct a single item of `egressRules`.
    //
    // user can define egress rules too, uses the same structure as ingressRules
    egressRules: {
      // Transforms each element using the function f.
      mapPorts(f): { ports: std.map(f, super.ports) },
      // Transforms each element using the function f.
      mapSelectors(f): { selectors: std.map(f, super.selectors) },
      // Helpers to construct a single item of `ports`.
      ports: {
        withPort(port): { port: port },
        withProtocol(protocol): { protocol: protocol },
      },
      // Helpers to construct a single item of `selectors`.
      selectors: {
        ipBlock: {
          // Default: `"169.254.0.0/16"`
          withCidr(cidr): { ipBlock+: { cidr: cidr } },
        },
        withIpBlock(ipBlock): { ipBlock: ipBlock },
        // **Note:** This function merges passed data with existing values
        withIpBlockMixin(ipBlock): { ipBlock+: ipBlock },
        withNamespaceSelector(namespaceSelector): { namespaceSelector: namespaceSelector },
        // **Note:** This function merges passed data with existing values
        withNamespaceSelectorMixin(namespaceSelector): { namespaceSelector+: namespaceSelector },
      },
      withPorts(ports): { ports: if std.isArray(v=ports) then ports else [ports] },
      // **Note:** This function appends passed data to existing values
      withPortsMixin(ports): { ports+: if std.isArray(v=ports) then ports else [ports] },
      withSelectors(selectors): { selectors: if std.isArray(v=selectors) then selectors else [selectors] },
      // **Note:** This function appends passed data to existing values
      withSelectorsMixin(selectors): { selectors+: if std.isArray(v=selectors) then selectors else [selectors] },
    },
    // Transforms each element using the function f.
    mapEgressRules(f): { networkPolicy+: { egressRules: std.map(f, super.egressRules) } },
    // Transforms each element using the function f.
    mapIngressRules(f): { networkPolicy+: { ingressRules: std.map(f, super.ingressRules) } },
    // Annotations for NetworkPolicy
    withAnnotations(annotations): { networkPolicy+: { annotations: annotations } },
    // Annotations for NetworkPolicy
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { networkPolicy+: { annotations+: annotations } },
    // user can define egress rules too, uses the same structure as ingressRules
    withEgressRules(egressRules): { networkPolicy+: { egressRules: if std.isArray(v=egressRules) then egressRules else [egressRules] } },
    // user can define egress rules too, uses the same structure as ingressRules
    //
    // **Note:** This function appends passed data to existing values
    withEgressRulesMixin(egressRules): { networkPolicy+: { egressRules+: if std.isArray(v=egressRules) then egressRules else [egressRules] } },
    // whether NetworkPolicy for Redis StatefulSets should be created. when enabled, inter-Redis connectivity is created
    //
    // Default: `false`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // User defined ingress rules that Redis should permit into. Uses the format defined in https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/#label-selectors
    withIngressRules(ingressRules): { networkPolicy+: { ingressRules: if std.isArray(v=ingressRules) then ingressRules else [ingressRules] } },
    // User defined ingress rules that Redis should permit into. Uses the format defined in https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/#label-selectors
    //
    // **Note:** This function appends passed data to existing values
    withIngressRulesMixin(ingressRules): { networkPolicy+: { ingressRules+: if std.isArray(v=ingressRules) then ingressRules else [ingressRules] } },
    // Labels for NetworkPolicy
    withLabels(labels): { networkPolicy+: { labels: labels } },
    // Labels for NetworkPolicy
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { networkPolicy+: { labels+: labels } },
  },
  persistentVolume: {
    // Transforms each element using the function f.
    mapAccessModes(f): { persistentVolume+: { accessModes: std.map(f, super.accessModes) } },
    // Persistent volume access modes
    withAccessModes(accessModes): { persistentVolume+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // Persistent volume access modes
    //
    // **Note:** This function appends passed data to existing values
    withAccessModesMixin(accessModes): { persistentVolume+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // Annotations for the volume
    withAnnotations(annotations): { persistentVolume+: { annotations: annotations } },
    // Annotations for the volume
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { persistentVolume+: { annotations+: annotations } },
    // Enable persistent volume
    //
    // Default: `true`
    withEnabled(enabled): { persistentVolume+: { enabled: enabled } },
    // Labels for the volume
    withLabels(labels): { persistentVolume+: { labels: labels } },
    // Labels for the volume
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { persistentVolume+: { labels+: labels } },
    // Persistent volume size
    //
    // Default: `"10Gi"`
    withSize(size): { persistentVolume+: { size: size } },
    // redis-ha data Persistent Volume Storage Class
    withStorageClass(storageClass): { persistentVolume+: { storageClass: storageClass } },
  },
  // StatefulSet PVC retention policy. Requires Kubernetes 1.27+; ignored when `persistentVolume.enabled` is false. `Delete` removes the PVCs (data loss) on `helm uninstall` (whenDeleted) or scale-down (whenScaled).
  persistentVolumeClaimRetentionPolicy: {
    // Enable StatefulSet PersistentVolumeClaim retention policy
    //
    // Default: `false`
    withEnabled(enabled): { persistentVolumeClaimRetentionPolicy+: { enabled: enabled } },
    // PVC retention when the StatefulSet is deleted (`helm uninstall`). Allowed values: Retain, Delete (data loss)
    //
    // Default: `"Retain"`
    withWhenDeleted(whenDeleted): { persistentVolumeClaimRetentionPolicy+: { whenDeleted: whenDeleted } },
    // PVC retention when the StatefulSet is scaled down. Allowed values: Retain, Delete (data loss)
    //
    // Default: `"Retain"`
    withWhenScaled(whenScaled): { persistentVolumeClaimRetentionPolicy+: { whenScaled: whenScaled } },
  },
  prometheusRule: {
    // Transforms each element using the function f.
    mapRules(f): { prometheusRule+: { rules: std.map(f, super.rules) } },
    // Additional labels to be set in metadata.
    withAdditionalLabels(additionalLabels): { prometheusRule+: { additionalLabels: additionalLabels } },
    // Additional labels to be set in metadata.
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { prometheusRule+: { additionalLabels+: additionalLabels } },
    // If true, creates a Prometheus Operator PrometheusRule.
    //
    // Default: `false`
    withEnabled(enabled): { prometheusRule+: { enabled: enabled } },
    // How often rules in the group are evaluated (falls back to `global.evaluation_interval` if not set).
    //
    // Default: `"10s"`
    withInterval(interval): { prometheusRule+: { interval: interval } },
    // Namespace which Prometheus is running in.
    withNamespace(namespace): { prometheusRule+: { namespace: namespace } },
    // Rules spec template (see https://github.com/prometheus-operator/prometheus-operator/blob/master/Documentation/api.md#rule).
    withRules(rules): { prometheusRule+: { rules: if std.isArray(v=rules) then rules else [rules] } },
    // Rules spec template (see https://github.com/prometheus-operator/prometheus-operator/blob/master/Documentation/api.md#rule).
    //
    // **Note:** This function appends passed data to existing values
    withRulesMixin(rules): { prometheusRule+: { rules+: if std.isArray(v=rules) then rules else [rules] } },
  },
  rbac: {
    // Create and use RBAC resources
    //
    // Default: `true`
    withCreate(create): { rbac+: { create: create } },
  },
  redis: {
    availabilityZone: {
      // (bool) Set the Valkey 8+ `availability-zone` directive per pod from its `topology.kubernetes.io/zone` pod label so zone-aware clients can prefer in-zone replicas. Requires a cluster that exposes the node zone as a pod label (verified on Kubernetes 1.35) and a Valkey image; Redis rejects the directive.
      //
      // Default: `false`
      withEnabled(enabled): { redis+: { availabilityZone+: { enabled: enabled } } },
    },
    // Any valid redis config options in this section will be applied to each server, For multi-value configs use list instead of string (for example loadmodule) (see below) (default: see values.yaml)
    config: {
      // Max memory to use for each redis instance. Default is unlimited.
      //
      // Default: `"0"`
      withMaxmemory(maxmemory): { redis+: { config+: { maxmemory: maxmemory } } },
      // Max memory policy to use for each redis instance. Default is volatile-lru.
      //
      // Default: `"volatile-lru"`
      withMaxmemoryPolicy(maxmemoryPolicy): { redis+: { config+: { 'maxmemory-policy': maxmemoryPolicy } } },
      // Value in seconds
      //
      // Default: `5`
      withMinReplicasMaxLag(minReplicasMaxLag): { redis+: { config+: { 'min-replicas-max-lag': minReplicasMaxLag } } },
      // For all available options see http://download.redis.io/redis-stable/redis.conf
      //
      // Default: `1`
      withMinReplicasToWrite(minReplicasToWrite): { redis+: { config+: { 'min-replicas-to-write': minReplicasToWrite } } },
      // Default: `"yes"`
      withRdbchecksum(rdbchecksum): { redis+: { config+: { rdbchecksum: rdbchecksum } } },
      // Default: `"yes"`
      withRdbcompression(rdbcompression): { redis+: { config+: { rdbcompression: rdbcompression } } },
      // When enabled, directly sends the RDB over the wire to slaves, without using the disk as intermediate storage. Default is false.
      //
      // Default: `"yes"`
      withReplDisklessSync(replDisklessSync): { redis+: { config+: { 'repl-diskless-sync': replDisklessSync } } },
      // Please note that local (on-disk) RDBs will still be created when re-syncing with a new slave. The only way to prevent this is to enable diskless replication.
      //
      // Default: `"900 1"`
      withSave(save): { redis+: { config+: { save: save } } },
    },
    // Container Lifecycle Hooks for redis container Ref: https://kubernetes.io/docs/concepts/containers/container-lifecycle-hooks/ (default: see values.yaml)
    lifecycle: {
      preStop: {
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { redis+: { lifecycle+: { preStop+: { exec+: { command: std.map(f, super.command) } } } } },
          withCommand(command): { redis+: { lifecycle+: { preStop+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } } },
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { redis+: { lifecycle+: { preStop+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } } },
        },
        withExec(exec): { redis+: { lifecycle+: { preStop+: { exec: exec } } } },
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { redis+: { lifecycle+: { preStop+: { exec+: exec } } } },
      },
      withPreStop(preStop): { redis+: { lifecycle+: { preStop: preStop } } },
      // **Note:** This function merges passed data with existing values
      withPreStopMixin(preStop): { redis+: { lifecycle+: { preStop+: preStop } } },
    },
    // Liveness probe parameters for redis container
    livenessProbe: {
      // Enable the Liveness Probe
      //
      // Default: `true`
      withEnabled(enabled): { redis+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for liveness probe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { redis+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay in seconds for liveness probe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { redis+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Replaces the whole liveness probe when set (rendered as-is, ignores `enabled` and the other probe fields)
      withOverride(override): { redis+: { livenessProbe+: { override: override } } },
      // Replaces the whole liveness probe when set (rendered as-is, ignores `enabled` and the other probe fields)
      //
      // **Note:** This function merges passed data with existing values
      withOverrideMixin(override): { redis+: { livenessProbe+: { override+: override } } },
      // Period in seconds after which liveness probe will be repeated
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { redis+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for liveness probe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { redis+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for liveness probe
      //
      // Default: `15`
      withTimeoutSeconds(timeoutSeconds): { redis+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapCustomArgs(f): { redis+: { customArgs: std.map(f, super.customArgs) } },
    // Transforms each element using the function f.
    mapCustomCommand(f): { redis+: { customCommand: std.map(f, super.customCommand) } },
    // Transforms each element using the function f.
    mapDisableCommands(f): { redis+: { disableCommands: std.map(f, super.disableCommands) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { redis+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { redis+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Readiness probe parameters for redis container
    readinessProbe: {
      // Enable the Readiness Probe
      //
      // Default: `true`
      withEnabled(enabled): { redis+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readiness probe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { redis+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay in seconds for readiness probe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { redis+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Replaces the whole readiness probe when set (rendered as-is, ignores `enabled` and the other probe fields)
      withOverride(override): { redis+: { readinessProbe+: { override: override } } },
      // Replaces the whole readiness probe when set (rendered as-is, ignores `enabled` and the other probe fields)
      //
      // **Note:** This function merges passed data with existing values
      withOverrideMixin(override): { redis+: { readinessProbe+: { override+: override } } },
      // Period in seconds after which readiness probe will be repeated
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { redis+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readiness probe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { redis+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readiness probe
      //
      // Default: `15`
      withTimeoutSeconds(timeoutSeconds): { redis+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Startup probe parameters for redis container
    startupProbe: {
      // Enable Startup Probe
      //
      // Default: `true`
      withEnabled(enabled): { redis+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startup probe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { redis+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay in seconds for startup probe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { redis+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Replaces the whole startup probe when set (rendered as-is, ignores `enabled` and the other probe fields)
      withOverride(override): { redis+: { startupProbe+: { override: override } } },
      // Replaces the whole startup probe when set (rendered as-is, ignores `enabled` and the other probe fields)
      //
      // **Note:** This function merges passed data with existing values
      withOverrideMixin(override): { redis+: { startupProbe+: { override+: override } } },
      // Period in seconds after which startup probe will be repeated
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { redis+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startup probe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { redis+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startup probe
      //
      // Default: `15`
      withTimeoutSeconds(timeoutSeconds): { redis+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Update strategy for Redis StatefulSet ref: https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/#update-strategies
    updateStrategy: {
      // Default: `"RollingUpdate"`
      withType(type): { redis+: { updateStrategy+: { type: type } } },
    },
    // Annotations for the redis statefulset
    withAnnotations(annotations): { redis+: { annotations: annotations } },
    // Annotations for the redis statefulset
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { redis+: { annotations+: annotations } },
    // It is possible to disable client side certificates authentication when "authClients" is set to "no"
    //
    // Default: `""`
    withAuthClients(authClients): { redis+: { authClients: authClients } },
    withAvailabilityZone(availabilityZone): { redis+: { availabilityZone: availabilityZone } },
    // **Note:** This function merges passed data with existing values
    withAvailabilityZoneMixin(availabilityZone): { redis+: { availabilityZone+: availabilityZone } },
    // Any valid redis config options in this section will be applied to each server, For multi-value configs use list instead of string (for example loadmodule) (see below) (default: see values.yaml)
    withConfig(config): { redis+: { config: config } },
    // Any valid redis config options in this section will be applied to each server, For multi-value configs use list instead of string (for example loadmodule) (see below) (default: see values.yaml)
    //
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { redis+: { config+: config } },
    // Allows overriding the redis container arguments
    withCustomArgs(customArgs): { redis+: { customArgs: if std.isArray(v=customArgs) then customArgs else [customArgs] } },
    // Allows overriding the redis container arguments
    //
    // **Note:** This function appends passed data to existing values
    withCustomArgsMixin(customArgs): { redis+: { customArgs+: if std.isArray(v=customArgs) then customArgs else [customArgs] } },
    // Allows overriding the redis container command
    withCustomCommand(customCommand): { redis+: { customCommand: if std.isArray(v=customCommand) then customCommand else [customCommand] } },
    // Allows overriding the redis container command
    //
    // **Note:** This function appends passed data to existing values
    withCustomCommandMixin(customCommand): { redis+: { customCommand+: if std.isArray(v=customCommand) then customCommand else [customCommand] } },
    // (string) Allows for custom redis.conf files to be applied. If this is used then `redis.config` is ignored
    withCustomConfig(customConfig): { redis+: { customConfig: customConfig } },
    // Array with commands to disable
    withDisableCommands(disableCommands): { redis+: { disableCommands: if std.isArray(v=disableCommands) then disableCommands else [disableCommands] } },
    // Array with commands to disable
    //
    // **Note:** This function appends passed data to existing values
    withDisableCommandsMixin(disableCommands): { redis+: { disableCommands+: if std.isArray(v=disableCommands) then disableCommands else [disableCommands] } },
    // Load environment variables from ConfigMap/Secret
    withEnvFrom(envFrom): { redis+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Load environment variables from ConfigMap/Secret
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { redis+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // additional volumeMounts for Redis container
    withExtraVolumeMounts(extraVolumeMounts): { redis+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // additional volumeMounts for Redis container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { redis+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Container Lifecycle Hooks for redis container Ref: https://kubernetes.io/docs/concepts/containers/container-lifecycle-hooks/ (default: see values.yaml)
    withLifecycle(lifecycle): { redis+: { lifecycle: lifecycle } },
    // Container Lifecycle Hooks for redis container Ref: https://kubernetes.io/docs/concepts/containers/container-lifecycle-hooks/ (default: see values.yaml)
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { redis+: { lifecycle+: lifecycle } },
    // Liveness probe parameters for redis container
    withLivenessProbe(livenessProbe): { redis+: { livenessProbe: livenessProbe } },
    // Liveness probe parameters for redis container
    //
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { redis+: { livenessProbe+: livenessProbe } },
    // Redis convention for naming the cluster group: must match `^[\\w-\\.]+$` and can be templated
    //
    // Default: `"mymaster"`
    withMasterGroupName(masterGroupName): { redis+: { masterGroupName: masterGroupName } },
    // Configure the 'minReadySeconds' parameter to StatefulSet ref: https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/#minreadyseconds
    //
    // Default: `0`
    withMinReadySeconds(minReadySeconds): { redis+: { minReadySeconds: minReadySeconds } },
    // Annotations to be added to the redis statefulset pods
    withPodAnnotations(podAnnotations): { redis+: { podAnnotations: podAnnotations } },
    // Annotations to be added to the redis statefulset pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { redis+: { podAnnotations+: podAnnotations } },
    // Port to access the redis service
    //
    // Default: `6379`
    withPort(port): { redis+: { port: port } },
    // Readiness probe parameters for redis container
    withReadinessProbe(readinessProbe): { redis+: { readinessProbe: readinessProbe } },
    // Readiness probe parameters for redis container
    //
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { redis+: { readinessProbe+: readinessProbe } },
    // CPU/Memory for master/slave nodes resource requests/limits
    withResources(resources): { redis+: { resources: resources } },
    // CPU/Memory for master/slave nodes resource requests/limits
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { redis+: { resources+: resources } },
    // Startup probe parameters for redis container
    withStartupProbe(startupProbe): { redis+: { startupProbe: startupProbe } },
    // Startup probe parameters for redis container
    //
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { redis+: { startupProbe+: startupProbe } },
    // Increase terminationGracePeriodSeconds to allow writing large RDB snapshots. (k8s default is 30s) ref: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/#pod-termination-forced
    //
    // Default: `60`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { redis+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // (int) TLS Port to access the redis service
    withTlsPort(tlsPort): { redis+: { tlsPort: tlsPort } },
    // (bool) Configures redis with tls-replication parameter, if true sets "tls-replication yes" in redis.conf
    withTlsReplication(tlsReplication): { redis+: { tlsReplication: tlsReplication } },
    // Update strategy for Redis StatefulSet ref: https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/#update-strategies
    withUpdateStrategy(updateStrategy): { redis+: { updateStrategy: updateStrategy } },
    // Update strategy for Redis StatefulSet ref: https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/#update-strategies
    //
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { redis+: { updateStrategy+: updateStrategy } },
  },
  restore: {
    redis: {
      // Default: `""`
      withSource(source): { restore+: { redis+: { source: source } } },
    },
    s3: {
      // Restore init container - AWS AWS_ACCESS_KEY_ID to access restore.s3.source
      //
      // Default: `""`
      withAccessKey(accessKey): { restore+: { s3+: { access_key: accessKey } } },
      // Restore init container - AWS AWS_REGION to access restore.s3.source
      //
      // Default: `""`
      withRegion(region): { restore+: { s3+: { region: region } } },
      // Restore init container - AWS AWS_SECRET_ACCESS_KEY to access restore.s3.source
      //
      // Default: `""`
      withSecretKey(secretKey): { restore+: { s3+: { secret_key: secretKey } } },
      // Restore init container - AWS S3 location of dump - i.e. s3://bucket/dump.rdb or false
      //
      // Default: `""`
      withSource(source): { restore+: { s3+: { source: source } } },
    },
    ssh: {
      // Restore init container - SSH private key to scp restore.ssh.source to init container. Key should be in one line separated with \n. i.e. `-----BEGIN RSA PRIVATE KEY-----\n...\n...\n-----END RSA PRIVATE KEY-----`
      //
      // Default: `""`
      withKey(key): { restore+: { ssh+: { key: key } } },
      // Restore init container - SSH scp location of dump - i.e. user@server:/path/dump.rdb or false
      //
      // Default: `""`
      withSource(source): { restore+: { ssh+: { source: source } } },
    },
    // Set existingSecret to true to use secret specified in existingSecret above
    //
    // Default: `false`
    withExistingSecret(existingSecret): { restore+: { existingSecret: existingSecret } },
    withRedis(redis): { restore+: { redis: redis } },
    // **Note:** This function merges passed data with existing values
    withRedisMixin(redis): { restore+: { redis+: redis } },
    // Removes stray `temp-*.rdb` files from the data volume before Redis starts. Runs only on pod (re)creation, not on in-place container restarts; ignored without a persistent volume.
    //
    // Default: `false`
    withRemoveStaleTemporaryFiles(removeStaleTemporaryFiles): { restore+: { removeStaleTemporaryFiles: removeStaleTemporaryFiles } },
    withS3(s3): { restore+: { s3: s3 } },
    // **Note:** This function merges passed data with existing values
    withS3Mixin(s3): { restore+: { s3+: s3 } },
    withSsh(ssh): { restore+: { ssh: ssh } },
    // **Note:** This function merges passed data with existing values
    withSshMixin(ssh): { restore+: { ssh+: ssh } },
    // Timeout for the restore
    //
    // Default: `600`
    withTimeout(timeout): { restore+: { timeout: timeout } },
  },
  // Security context to be added to the Redis StatefulSet.
  securityContext: {
    // Default: `1000`
    withFsGroup(fsGroup): { securityContext+: { fsGroup: fsGroup } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `1000`
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
  },
  sentinel: {
    // Valid sentinel config options in this section will be applied as config options to each sentinel (see below) (default: see values.yaml)
    config: {
      // Default: `10000`
      withDownAfterMilliseconds(downAfterMilliseconds): { sentinel+: { config+: { 'down-after-milliseconds': downAfterMilliseconds } } },
      // Default: `180000`
      withFailoverTimeout(failoverTimeout): { sentinel+: { config+: { 'failover-timeout': failoverTimeout } } },
      // Default: `10000`
      withMaxclients(maxclients): { sentinel+: { config+: { maxclients: maxclients } } },
      // Default: `5`
      withParallelSyncs(parallelSyncs): { sentinel+: { config+: { 'parallel-syncs': parallelSyncs } } },
    },
    // Container Lifecycle Hooks for sentinel container. The default preStop hook keeps sentinel up until the local redis is no longer master; overriding `lifecycle` replaces it. A terminating replica takes up to ~12s longer. Ref: https://kubernetes.io/docs/concepts/containers/container-lifecycle-hooks/ (default: see values.yaml)
    lifecycle: {
      preStop: {
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { sentinel+: { lifecycle+: { preStop+: { exec+: { command: std.map(f, super.command) } } } } },
          withCommand(command): { sentinel+: { lifecycle+: { preStop+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } } },
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { sentinel+: { lifecycle+: { preStop+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } } },
        },
        withExec(exec): { sentinel+: { lifecycle+: { preStop+: { exec: exec } } } },
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { sentinel+: { lifecycle+: { preStop+: { exec+: exec } } } },
      },
      withPreStop(preStop): { sentinel+: { lifecycle+: { preStop: preStop } } },
      // **Note:** This function merges passed data with existing values
      withPreStopMixin(preStop): { sentinel+: { lifecycle+: { preStop+: preStop } } },
    },
    livenessProbe: {
      // Default: `true`
      withEnabled(enabled): { sentinel+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for liveness probe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { sentinel+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay in seconds for liveness probe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { sentinel+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Replaces the whole liveness probe when set (rendered as-is, ignores `enabled` and the other probe fields)
      withOverride(override): { sentinel+: { livenessProbe+: { override: override } } },
      // Replaces the whole liveness probe when set (rendered as-is, ignores `enabled` and the other probe fields)
      //
      // **Note:** This function merges passed data with existing values
      withOverrideMixin(override): { sentinel+: { livenessProbe+: { override+: override } } },
      // Period in seconds after which liveness probe will be repeated
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { sentinel+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for liveness probe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { sentinel+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for liveness probe
      //
      // Default: `15`
      withTimeoutSeconds(timeoutSeconds): { sentinel+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapCustomArgs(f): { sentinel+: { customArgs: std.map(f, super.customArgs) } },
    // Transforms each element using the function f.
    mapCustomCommand(f): { sentinel+: { customCommand: std.map(f, super.customCommand) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { sentinel+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    readinessProbe: {
      // Default: `true`
      withEnabled(enabled): { sentinel+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readiness probe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { sentinel+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay in seconds for readiness probe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { sentinel+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Replaces the whole readiness probe when set (rendered as-is, ignores `enabled` and the other probe fields)
      withOverride(override): { sentinel+: { readinessProbe+: { override: override } } },
      // Replaces the whole readiness probe when set (rendered as-is, ignores `enabled` and the other probe fields)
      //
      // **Note:** This function merges passed data with existing values
      withOverrideMixin(override): { sentinel+: { readinessProbe+: { override+: override } } },
      // Period in seconds after which readiness probe will be repeated
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { sentinel+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readiness probe
      //
      // Default: `3`
      withSuccessThreshold(successThreshold): { sentinel+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readiness probe
      //
      // Default: `15`
      withTimeoutSeconds(timeoutSeconds): { sentinel+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Startup probe parameters for redis container
    startupProbe: {
      // Enable Startup Probe
      //
      // Default: `true`
      withEnabled(enabled): { sentinel+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startup probe
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { sentinel+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay in seconds for startup probe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { sentinel+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Replaces the whole startup probe when set (rendered as-is, ignores `enabled` and the other probe fields)
      withOverride(override): { sentinel+: { startupProbe+: { override: override } } },
      // Replaces the whole startup probe when set (rendered as-is, ignores `enabled` and the other probe fields)
      //
      // **Note:** This function merges passed data with existing values
      withOverrideMixin(override): { sentinel+: { startupProbe+: { override+: override } } },
      // Period in seconds after which startup probe will be repeated
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { sentinel+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startup probe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { sentinel+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startup probe
      //
      // Default: `15`
      withTimeoutSeconds(timeoutSeconds): { sentinel+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // (bool) Configures sentinel with announce-hostnames parameter, if true sets "announce-hostnames yes" in sentinel.conf
    withAnnounceHostnames(announceHostnames): { sentinel+: { announceHostnames: announceHostnames } },
    // Enables or disables sentinel AUTH (Requires `sentinel.password` to be set)
    //
    // Default: `false`
    withAuth(auth): { sentinel+: { auth: auth } },
    // It is possible to disable client side certificates authentication when "authClients" is set to "no"
    //
    // Default: `""`
    withAuthClients(authClients): { sentinel+: { authClients: authClients } },
    // The key holding the sentinel password in an existing secret.
    //
    // Default: `"sentinel-password"`
    withAuthKey(authKey): { sentinel+: { authKey: authKey } },
    withBind(bind): { sentinel+: { bind: bind } },
    // Valid sentinel config options in this section will be applied as config options to each sentinel (see below) (default: see values.yaml)
    withConfig(config): { sentinel+: { config: config } },
    // Valid sentinel config options in this section will be applied as config options to each sentinel (see below) (default: see values.yaml)
    //
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { sentinel+: { config+: config } },
    withCustomArgs(customArgs): { sentinel+: { customArgs: if std.isArray(v=customArgs) then customArgs else [customArgs] } },
    // **Note:** This function appends passed data to existing values
    withCustomArgsMixin(customArgs): { sentinel+: { customArgs+: if std.isArray(v=customArgs) then customArgs else [customArgs] } },
    withCustomCommand(customCommand): { sentinel+: { customCommand: if std.isArray(v=customCommand) then customCommand else [customCommand] } },
    // **Note:** This function appends passed data to existing values
    withCustomCommandMixin(customCommand): { sentinel+: { customCommand+: if std.isArray(v=customCommand) then customCommand else [customCommand] } },
    // Allows for custom sentinel.conf files to be applied. If this is used then `sentinel.config` is ignored
    //
    // Default: `""`
    withCustomConfig(customConfig): { sentinel+: { customConfig: customConfig } },
    // An existing secret containing a key defined by `sentinel.authKey` that configures `requirepass` in the conf parameters (Requires `sentinel.auth: enabled`, cannot be used in conjunction with `.Values.sentinel.password`) Supports templates like "{{ .Release.Name }}-sentinel-creds"
    //
    // Default: `""`
    withExistingSecret(existingSecret): { sentinel+: { existingSecret: existingSecret } },
    // additional volumeMounts for Sentinel container
    withExtraVolumeMounts(extraVolumeMounts): { sentinel+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // additional volumeMounts for Sentinel container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { sentinel+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Container Lifecycle Hooks for sentinel container. The default preStop hook keeps sentinel up until the local redis is no longer master; overriding `lifecycle` replaces it. A terminating replica takes up to ~12s longer. Ref: https://kubernetes.io/docs/concepts/containers/container-lifecycle-hooks/ (default: see values.yaml)
    withLifecycle(lifecycle): { sentinel+: { lifecycle: lifecycle } },
    // Container Lifecycle Hooks for sentinel container. The default preStop hook keeps sentinel up until the local redis is no longer master; overriding `lifecycle` replaces it. A terminating replica takes up to ~12s longer. Ref: https://kubernetes.io/docs/concepts/containers/container-lifecycle-hooks/ (default: see values.yaml)
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { sentinel+: { lifecycle+: lifecycle } },
    withLivenessProbe(livenessProbe): { sentinel+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { sentinel+: { livenessProbe+: livenessProbe } },
    // (string) A password that configures a `requirepass` in the conf parameters (Requires `sentinel.auth: enabled`)
    withPassword(password): { sentinel+: { password: password } },
    // Port to access the sentinel service
    //
    // Default: `26379`
    withPort(port): { sentinel+: { port: port } },
    // Minimum number of nodes expected to be live.
    //
    // Default: `2`
    withQuorum(quorum): { sentinel+: { quorum: quorum } },
    withReadinessProbe(readinessProbe): { sentinel+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { sentinel+: { readinessProbe+: readinessProbe } },
    // (bool) Configures sentinel with resolve-hostnames parameter, if true sets "resolve-hostnames yes" in sentinel.conf
    withResolveHostnames(resolveHostnames): { sentinel+: { resolveHostnames: resolveHostnames } },
    // CPU/Memory for sentinel node resource requests/limits
    withResources(resources): { sentinel+: { resources: resources } },
    // CPU/Memory for sentinel node resource requests/limits
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { sentinel+: { resources+: resources } },
    // Startup probe parameters for redis container
    withStartupProbe(startupProbe): { sentinel+: { startupProbe: startupProbe } },
    // Startup probe parameters for redis container
    //
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { sentinel+: { startupProbe+: startupProbe } },
    // (int) TLS Port to access the sentinel service
    withTlsPort(tlsPort): { sentinel+: { tlsPort: tlsPort } },
    // (bool) Configures sentinel with tls-replication parameter, if true sets "tls-replication yes" in sentinel.conf
    withTlsReplication(tlsReplication): { sentinel+: { tlsReplication: tlsReplication } },
  },
  serviceAccount: {
    // Annotations to be added to the service account for the redis statefulset
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations to be added to the service account for the redis statefulset
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // opt in/out of automounting API credentials into container. Ref: https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/
    //
    // Default: `false`
    withAutomountToken(automountToken): { serviceAccount+: { automountToken: automountToken } },
    // Specifies whether a ServiceAccount should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the ServiceAccount to use. If not set and create is true, a name is generated using the redis-ha.fullname template
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  splitBrainDetection: {
    // Liveness probe for the split-brain-fix container. Rendered as-is, so any Kubernetes probe fields are accepted
    livenessProbe: {
      exec: {
        // Transforms each element using the function f.
        mapCommand(f): { splitBrainDetection+: { livenessProbe+: { exec+: { command: std.map(f, super.command) } } } },
        withCommand(command): { splitBrainDetection+: { livenessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
        // **Note:** This function appends passed data to existing values
        withCommandMixin(command): { splitBrainDetection+: { livenessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
      },
      withExec(exec): { splitBrainDetection+: { livenessProbe+: { exec: exec } } },
      // **Note:** This function merges passed data with existing values
      withExecMixin(exec): { splitBrainDetection+: { livenessProbe+: { exec+: exec } } },
      // Failure threshold for liveness probe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { splitBrainDetection+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay in seconds for liveness probe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { splitBrainDetection+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period in seconds after which liveness probe will be repeated
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { splitBrainDetection+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for liveness probe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { splitBrainDetection+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for liveness probe
      //
      // Default: `15`
      withTimeoutSeconds(timeoutSeconds): { splitBrainDetection+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Readiness probe for the split-brain-fix container. Rendered as-is, so any Kubernetes probe fields are accepted
    readinessProbe: {
      exec: {
        // Transforms each element using the function f.
        mapCommand(f): { splitBrainDetection+: { readinessProbe+: { exec+: { command: std.map(f, super.command) } } } },
        withCommand(command): { splitBrainDetection+: { readinessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
        // **Note:** This function appends passed data to existing values
        withCommandMixin(command): { splitBrainDetection+: { readinessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
      },
      withExec(exec): { splitBrainDetection+: { readinessProbe+: { exec: exec } } },
      // **Note:** This function merges passed data with existing values
      withExecMixin(exec): { splitBrainDetection+: { readinessProbe+: { exec+: exec } } },
      // Failure threshold for readiness probe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { splitBrainDetection+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay in seconds for readiness probe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { splitBrainDetection+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period in seconds after which readiness probe will be repeated
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { splitBrainDetection+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readiness probe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { splitBrainDetection+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readiness probe
      //
      // Default: `15`
      withTimeoutSeconds(timeoutSeconds): { splitBrainDetection+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Interval between redis sentinel and server split brain checks (in seconds)
    //
    // Default: `60`
    withInterval(interval): { splitBrainDetection+: { interval: interval } },
    // Liveness probe for the split-brain-fix container. Rendered as-is, so any Kubernetes probe fields are accepted
    withLivenessProbe(livenessProbe): { splitBrainDetection+: { livenessProbe: livenessProbe } },
    // Liveness probe for the split-brain-fix container. Rendered as-is, so any Kubernetes probe fields are accepted
    //
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { splitBrainDetection+: { livenessProbe+: livenessProbe } },
    // Seconds between the masterless confirmation checks
    //
    // Default: `5`
    withMasterlessConfirmInterval(masterlessConfirmInterval): { splitBrainDetection+: { masterlessConfirmInterval: masterlessConfirmInterval } },
    // Consecutive checks that must find no master before the split-brain-fix container promotes a member
    //
    // Default: `5`
    withMasterlessConfirmations(masterlessConfirmations): { splitBrainDetection+: { masterlessConfirmations: masterlessConfirmations } },
    // Rounds of 10s the init container of pod 0 waits for a master to appear before it promotes itself, when no reachable member has a higher replication offset
    //
    // Default: `12`
    withMasterlessWaitRounds(masterlessWaitRounds): { splitBrainDetection+: { masterlessWaitRounds: masterlessWaitRounds } },
    // Consecutive checks that the master named by sentinel has not held the master role before it is healed
    //
    // Default: `3`
    withMaxStaleMasterFailures(maxStaleMasterFailures): { splitBrainDetection+: { maxStaleMasterFailures: maxStaleMasterFailures } },
    // Scans for a promotable member before the split-brain-fix container gives up, when none answers
    //
    // Default: `6`
    withPromoteScanAttempts(promoteScanAttempts): { splitBrainDetection+: { promoteScanAttempts: promoteScanAttempts } },
    // Readiness probe for the split-brain-fix container. Rendered as-is, so any Kubernetes probe fields are accepted
    withReadinessProbe(readinessProbe): { splitBrainDetection+: { readinessProbe: readinessProbe } },
    // Readiness probe for the split-brain-fix container. Rendered as-is, so any Kubernetes probe fields are accepted
    //
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { splitBrainDetection+: { readinessProbe+: readinessProbe } },
    // splitBrainDetection resources
    withResources(resources): { splitBrainDetection+: { resources: resources } },
    // splitBrainDetection resources
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { splitBrainDetection+: { resources+: resources } },
    // Default: `10`
    withRetryInterval(retryInterval): { splitBrainDetection+: { retryInterval: retryInterval } },
    // Startup probe for the split-brain-fix container. Rendered as-is; no probe is set when empty
    withStartupProbe(startupProbe): { splitBrainDetection+: { startupProbe: startupProbe } },
    // Startup probe for the split-brain-fix container. Rendered as-is; no probe is set when empty
    //
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { splitBrainDetection+: { startupProbe+: startupProbe } },
  },
  sysctlImage: {
    // Transforms each element using the function f.
    mapCommand(f): { sysctlImage+: { command: std.map(f, super.command) } },
    // sysctlImage command to execute
    withCommand(command): { sysctlImage+: { command: if std.isArray(v=command) then command else [command] } },
    // sysctlImage command to execute
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { sysctlImage+: { command+: if std.isArray(v=command) then command else [command] } },
    // Enable an init container to modify Kernel settings
    //
    // Default: `false`
    withEnabled(enabled): { sysctlImage+: { enabled: enabled } },
    // Mount the host `/sys` folder to `/host-sys`
    //
    // Default: `false`
    withMountHostSys(mountHostSys): { sysctlImage+: { mountHostSys: mountHostSys } },
    // sysctlImage Init container pull policy
    //
    // Default: `"Always"`
    withPullPolicy(pullPolicy): { sysctlImage+: { pullPolicy: pullPolicy } },
    // sysctlImage Init container registry
    //
    // Default: `"public.ecr.aws/docker/library"`
    withRegistry(registry): { sysctlImage+: { registry: registry } },
    // sysctlImage Init container name
    //
    // Default: `"busybox"`
    withRepository(repository): { sysctlImage+: { repository: repository } },
    // sysctlImage resources
    withResources(resources): { sysctlImage+: { resources: resources } },
    // sysctlImage resources
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { sysctlImage+: { resources+: resources } },
    // sysctlImage Init container tag
    //
    // Default: `"1.38.0"`
    withTag(tag): { sysctlImage+: { tag: tag } },
  },
  tls: {
    // Name of CA certificate file
    //
    // Default: `"ca.crt"`
    withCaCertFile(caCertFile): { tls+: { caCertFile: caCertFile } },
    // Name of certificate file
    //
    // Default: `"redis.crt"`
    withCertFile(certFile): { tls+: { certFile: certFile } },
    // (string) Name of Diffie-Hellman (DH) key exchange parameters file (Example: redis.dh)
    withDhParamsFile(dhParamsFile): { tls+: { dhParamsFile: dhParamsFile } },
    // Name of key file
    //
    // Default: `"redis.key"`
    withKeyFile(keyFile): { tls+: { keyFile: keyFile } },
  },
  topologySpreadConstraints: {
    // Transforms each element using the function f.
    mapMatchLabelKeys(f): { topologySpreadConstraints+: { matchLabelKeys: std.map(f, super.matchLabelKeys) } },
    // Enable topology spread constraints
    //
    // Default: `false`
    withEnabled(enabled): { topologySpreadConstraints+: { enabled: enabled } },
    // Pod label keys whose values are matched against the incoming pod, e.g. `[pod-template-hash, controller-revision-hash]` to spread each revision independently during rollouts. Keys the pod does not carry are ignored; requires Kubernetes 1.25+ (on by default from 1.27)
    withMatchLabelKeys(matchLabelKeys): { topologySpreadConstraints+: { matchLabelKeys: if std.isArray(v=matchLabelKeys) then matchLabelKeys else [matchLabelKeys] } },
    // Pod label keys whose values are matched against the incoming pod, e.g. `[pod-template-hash, controller-revision-hash]` to spread each revision independently during rollouts. Keys the pod does not carry are ignored; requires Kubernetes 1.25+ (on by default from 1.27)
    //
    // **Note:** This function appends passed data to existing values
    withMatchLabelKeysMixin(matchLabelKeys): { topologySpreadConstraints+: { matchLabelKeys+: if std.isArray(v=matchLabelKeys) then matchLabelKeys else [matchLabelKeys] } },
    // Max skew of pods tolerated
    //
    // Default: `""`
    withMaxSkew(maxSkew): { topologySpreadConstraints+: { maxSkew: maxSkew } },
    // Node taint inclusion policy (Honor or Ignore); empty preserves the Kubernetes default (Ignore). Needs the NodeInclusionPolicyInPodTopologySpread feature: beta and on by default from Kubernetes 1.26, GA in 1.33
    //
    // Default: `""`
    withNodeTaintsPolicy(nodeTaintsPolicy): { topologySpreadConstraints+: { nodeTaintsPolicy: nodeTaintsPolicy } },
    // Topology key for spread constraints
    //
    // Default: `""`
    withTopologyKey(topologyKey): { topologySpreadConstraints+: { topologyKey: topologyKey } },
    // Enforcement policy, hard or soft
    //
    // Default: `""`
    withWhenUnsatisfiable(whenUnsatisfiable): { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } },
  },
  // Additional affinities to add to the Redis server pods. Ref: https://kubernetes.io/docs/concepts/configuration/assign-pod-node/#affinity-and-anti-affinity
  withAdditionalAffinities(additionalAffinities): { additionalAffinities: additionalAffinities },
  // Additional affinities to add to the Redis server pods. Ref: https://kubernetes.io/docs/concepts/configuration/assign-pod-node/#affinity-and-anti-affinity
  //
  // **Note:** This function merges passed data with existing values
  withAdditionalAffinitiesMixin(additionalAffinities): { additionalAffinities+: additionalAffinities },
  // Override all other affinity settings for the Redis server pods with a string.
  //
  // Default: `""`
  withAffinity(affinity): { affinity: affinity },
  withAnnounceServices(announceServices): { announceServices: announceServices },
  // **Note:** This function merges passed data with existing values
  withAnnounceServicesMixin(announceServices): { announceServices+: announceServices },
  // Configures redis with AUTH (requirepass & masterauth conf params)
  //
  // Default: `false`
  withAuth(auth): { auth: auth },
  // Defines the key holding the redis password in existing secret.
  //
  // Default: `"auth"`
  withAuthKey(authKey): { authKey: authKey },
  // Annotations for auth secret
  withAuthSecretAnnotations(authSecretAnnotations): { authSecretAnnotations: authSecretAnnotations },
  // Annotations for auth secret
  //
  // **Note:** This function merges passed data with existing values
  withAuthSecretAnnotationsMixin(authSecretAnnotations): { authSecretAnnotations+: authSecretAnnotations },
  withConfigmap(configmap): { configmap: configmap },
  // **Note:** This function merges passed data with existing values
  withConfigmapMixin(configmap): { configmap+: configmap },
  withConfigmapTest(configmapTest): { configmapTest: configmapTest },
  // **Note:** This function merges passed data with existing values
  withConfigmapTestMixin(configmapTest): { configmapTest+: configmapTest },
  // Security context to be added to the Redis containers.
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // Security context to be added to the Redis containers.
  //
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  // Override the name of the data volume, also used as the prefix of the generated PVC name (`<dataVolumeOverride>-<statefulset-name>-<ordinal>`). Defaults to "data" when empty. Changing this on an existing release is destructive: `volumeClaimTemplates` are immutable so `helm upgrade` fails and existing PVCs are orphaned. Intended for new installs or migrations.
  //
  // Default: `""`
  withDataVolumeOverride(dataVolumeOverride): { dataVolumeOverride: dataVolumeOverride },
  // Configuration of `emptyDir`, used only if persistentVolume is disabled and no hostPath specified
  withEmptyDir(emptyDir): { emptyDir: emptyDir },
  // Configuration of `emptyDir`, used only if persistentVolume is disabled and no hostPath specified
  //
  // **Note:** This function merges passed data with existing values
  withEmptyDirMixin(emptyDir): { emptyDir+: emptyDir },
  // An existing secret containing a key defined by `authKey` that configures `requirepass` and `masterauth` in the conf parameters (Requires `auth: enabled`, cannot be used in conjunction with `.Values.redisPassword`)
  withExistingSecret(existingSecret): { existingSecret: existingSecret },
  withExporter(exporter): { exporter: exporter },
  // **Note:** This function merges passed data with existing values
  withExporterMixin(exporter): { exporter+: exporter },
  // Extra containers to include in StatefulSet
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // Extra containers to include in StatefulSet
  //
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // Extra init containers to include in StatefulSet
  withExtraInitContainers(extraInitContainers): { extraInitContainers: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  // Extra init containers to include in StatefulSet
  //
  // **Note:** This function appends passed data to existing values
  withExtraInitContainersMixin(extraInitContainers): { extraInitContainers+: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  // Labels added here are applied to all created resources
  withExtraLabels(extraLabels): { extraLabels: extraLabels },
  // Labels added here are applied to all created resources
  //
  // **Note:** This function merges passed data with existing values
  withExtraLabelsMixin(extraLabels): { extraLabels+: extraLabels },
  // Extra volumes to include in StatefulSet
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Extra volumes to include in StatefulSet
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Full name of the Redis HA Resources
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withHaproxy(haproxy): { haproxy: haproxy },
  // **Note:** This function merges passed data with existing values
  withHaproxyMixin(haproxy): { haproxy+: haproxy },
  // Whether the Redis server pods should be forced to run on separate nodes. This is accomplished by setting their AntiAffinity with requiredDuringSchedulingIgnoredDuringExecution as opposed to preferred. Ref: https://kubernetes.io/docs/concepts/configuration/assign-pod-node/#inter-pod-affinity-and-anti-affinity-beta-feature
  //
  // Default: `true`
  withHardAntiAffinity(hardAntiAffinity): { hardAntiAffinity: hardAntiAffinity },
  withHostPath(hostPath): { hostPath: hostPath },
  // **Note:** This function merges passed data with existing values
  withHostPathMixin(hostPath): { hostPath+: hostPath },
  // Image information for Redis HA ref: http://kubernetes.io/docs/user-guide/compute-resources/  Redis-compatible images such as valkey/valkey also work; see "Running Valkey" in the README.
  withImage(image): { image: image },
  // Image information for Redis HA ref: http://kubernetes.io/docs/user-guide/compute-resources/  Redis-compatible images such as valkey/valkey also work; see "Running Valkey" in the README.
  //
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Reference to one or more secrets to be used when pulling redis images
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Reference to one or more secrets to be used when pulling redis images
  //
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  withInit(init): { init: init },
  // **Note:** This function merges passed data with existing values
  withInitMixin(init): { init+: init },
  // ipFamilies for the headless and announce Services (e.g. ["IPv6"]). Empty = cluster default. Also applied to announce Services made headless via `announceServices.headless`. Changing the primary IP family of an existing Service is rejected by the API server, so existing releases must delete and recreate those Services.
  withIpFamilies(ipFamilies): { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] },
  // ipFamilies for the headless and announce Services (e.g. ["IPv6"]). Empty = cluster default. Also applied to announce Services made headless via `announceServices.headless`. Changing the primary IP family of an existing Service is rejected by the API server, so existing releases must delete and recreate those Services.
  //
  // **Note:** This function appends passed data to existing values
  withIpFamiliesMixin(ipFamilies): { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] },
  // ipFamilyPolicy for the headless and announce Services (e.g. SingleStack / PreferDualStack). Empty = cluster default. Changing the primary IP family of an existing Service is rejected by the API server, so existing releases must delete and recreate those Services.
  //
  // Default: `""`
  withIpFamilyPolicy(ipFamilyPolicy): { ipFamilyPolicy: ipFamilyPolicy },
  // Custom labels for the redis pod
  withLabels(labels): { labels: labels },
  // Custom labels for the redis pod
  //
  // **Note:** This function merges passed data with existing values
  withLabelsMixin(labels): { labels+: labels },
  // Name override for Redis HA resources
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  // Node labels for pod assignment
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPersistentVolume(persistentVolume): { persistentVolume: persistentVolume },
  // StatefulSet PVC retention policy. Requires Kubernetes 1.27+; ignored when `persistentVolume.enabled` is false. `Delete` removes the PVCs (data loss) on `helm uninstall` (whenDeleted) or scale-down (whenScaled).
  withPersistentVolumeClaimRetentionPolicy(persistentVolumeClaimRetentionPolicy): { persistentVolumeClaimRetentionPolicy: persistentVolumeClaimRetentionPolicy },
  // StatefulSet PVC retention policy. Requires Kubernetes 1.27+; ignored when `persistentVolume.enabled` is false. `Delete` removes the PVCs (data loss) on `helm uninstall` (whenDeleted) or scale-down (whenScaled).
  //
  // **Note:** This function merges passed data with existing values
  withPersistentVolumeClaimRetentionPolicyMixin(persistentVolumeClaimRetentionPolicy): { persistentVolumeClaimRetentionPolicy+: persistentVolumeClaimRetentionPolicy },
  // **Note:** This function merges passed data with existing values
  withPersistentVolumeMixin(persistentVolume): { persistentVolume+: persistentVolume },
  // Pod Disruption Budget rules
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // Pod Disruption Budget rules
  //
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  // The statefulset pod management policy
  //
  // Default: `"OrderedReady"`
  withPodManagementPolicy(podManagementPolicy): { podManagementPolicy: podManagementPolicy },
  // Kubernetes priorityClass name for the redis-ha-server pod
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withPrometheusRule(prometheusRule): { prometheusRule: prometheusRule },
  // **Note:** This function merges passed data with existing values
  withPrometheusRuleMixin(prometheusRule): { prometheusRule+: prometheusRule },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withRedis(redis): { redis: redis },
  // **Note:** This function merges passed data with existing values
  withRedisMixin(redis): { redis+: redis },
  // (string) A password that configures a `requirepass` and `masterauth` in the conf parameters (Requires `auth: enabled`)
  withRedisPassword(redisPassword): { redisPassword: redisPassword },
  // Number of redis master/slave
  //
  // Default: `3`
  withReplicas(replicas): { replicas: replicas },
  withRestore(restore): { restore: restore },
  // **Note:** This function merges passed data with existing values
  withRestoreMixin(restore): { restore+: restore },
  // Comma separated list of slaves which never get promoted to be master. Count starts with 0. Allowed values 1-9. i.e. 3,4 - 3th and 4th redis slave never make it to be master, where master is index 0.
  //
  // Default: `""`
  withRoReplicas(roReplicas): { ro_replicas: roReplicas },
  // Use an alternate scheduler, e.g. "stork". ref: https://kubernetes.io/docs/tasks/administer-cluster/configure-multiple-schedulers/
  //
  // Default: `""`
  withSchedulerName(schedulerName): { schedulerName: schedulerName },
  // Security context to be added to the Redis StatefulSet.
  withSecurityContext(securityContext): { securityContext: securityContext },
  // Security context to be added to the Redis StatefulSet.
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withSentinel(sentinel): { sentinel: sentinel },
  // **Note:** This function merges passed data with existing values
  withSentinelMixin(sentinel): { sentinel+: sentinel },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // Custom labels for redis service
  withServiceLabels(serviceLabels): { serviceLabels: serviceLabels },
  // Custom labels for redis service
  //
  // **Note:** This function merges passed data with existing values
  withServiceLabelsMixin(serviceLabels): { serviceLabels+: serviceLabels },
  withSplitBrainDetection(splitBrainDetection): { splitBrainDetection: splitBrainDetection },
  // **Note:** This function merges passed data with existing values
  withSplitBrainDetectionMixin(splitBrainDetection): { splitBrainDetection+: splitBrainDetection },
  // Suffix appended to the fullname to build the Redis server StatefulSet name (`<fullname>-<statefulSetSuffix>`). Changing this on an existing release is destructive: the new StatefulSet orphans the old one and its PVCs, and `volumeClaimTemplates` are immutable so `helm upgrade` fails. Intended for new installs or migrations.
  //
  // Default: `"server"`
  withStatefulSetSuffix(statefulSetSuffix): { statefulSetSuffix: statefulSetSuffix },
  withSysctlImage(sysctlImage): { sysctlImage: sysctlImage },
  // **Note:** This function merges passed data with existing values
  withSysctlImageMixin(sysctlImage): { sysctlImage+: sysctlImage },
  withTls(tls): { tls: tls },
  // **Note:** This function merges passed data with existing values
  withTlsMixin(tls): { tls+: tls },
  // Tolerations for pod assignment ref: https://kubernetes.io/docs/concepts/configuration/taint-and-toleration/
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Tolerations for pod assignment ref: https://kubernetes.io/docs/concepts/configuration/taint-and-toleration/
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: topologySpreadConstraints },
  // **Note:** This function merges passed data with existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: topologySpreadConstraints },
}
