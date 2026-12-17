Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486783;
	b=2gaB1fdKnLivepDjTVd12JLocAmsawtljzII5sFovTUdR0OvCG2PxksLGfIbMu9Ia/l7
	 HJnWuyf4ZyPdx7p/Vm9OWhs5IXnMNG6dtMUYEyf/XgCAhB+7ixEiJ5YQW58I+rFTbv0k8
	 E/DL/xk72Zbt9603zccUPciOmPK6HhjvazSOdiSycTKakgj5IPc1V/w77J5rKqD9MqTy1
	 aGey3pM72OneXkaGUDQc7oEh5hoV5Fq012VVi5qxpWt7Z1d9AYaWxMiuHgUraslX5q3bJ
	 fxepLYYWno3nB39WCU5Egv2UfJzP4/GtglDW37BUWD9VwQmUsd21nZvRilrpsLGdNww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XpBSU5kPTa3NzwoAMk9QSbF3//03rL4AuD5ts6dKLgY=;
	b=KQE0l5lEygChIfRaeMxEJRc/E6kk2oBHKcBLPVCUCSB2Cf7KU1A4QdMUjW9CrmzWEYlc
	 geYpbSAUIe4NQOEL0rNFpWJvXMfewb5EOcZFniSH69IffbX7z43ZQ/i6inPv0aH7uzvVd
	 /xOVf+hggJ7JEJXisAyhm/BDpY3wFmT2f3LkyvWnbVD+v0l/P5GJX10p0v5YYODddxdY9
	 Zj61a1l2OdP/U/+i/ctmSAA3QLIaqQdvwun5VAAxgpHLHOL+v67YeyvYUqtJvTAxx10w4
	 G6EzCdfE7pydpWLVbdXAvQ7qb3hdfDx+JSQ3aQLQ4uvROEqXs9736aAciUZ+dDJJNKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=boRYSSb9;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAD6606A320
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FAD6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=boRYSSb9
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso1140363eec.1
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486781; x=1798091581; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XpBSU5kPTa3NzwoAMk9QSbF3//03rL4AuD5ts6dKLgY=;
        b=boRYSSb940bMWPfM20F4e7FY+nmEAwd8MjWtHYmrqqEyhBOnblN56gHg3wYMt/tqN8
         hry6ZqcfMY/JpEGQa/Yz8zwBKhaUHs2v1jgDErg8uipbL1M6KYDwj1qa80S3EjM/bJ/+
         7I6HvwHgk1X4o6aBFxlkfTicjf1XatF4kZ/REWF3cYH5fo12lTgRanhTYKKn2RLNBIXZ
         M8gEbFU+cnrlLLPHg0GWugcxynqJI/dbxWT2QyjhHMdOjBlzNduUvHsipyVsiLUIZBvp
         peY88VE07ZGMK6JMmCX8itezAB58yLAwZdROwuiM1aH/ujZvreSwoV/XPPFIXP0oHDUA
         rUlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486781; x=1798091581;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XpBSU5kPTa3NzwoAMk9QSbF3//03rL4AuD5ts6dKLgY=;
        b=eq+K+WOPPXcG1yXWHpB3KQ2XJJTb3b0CRzMija6QimpJ2/4T+SYRASxiPsQU4XLVq+
         pioYglAM8eJYb1BINP+7b0Adwtt2fbHou26aib7MxJtA79e42iObrcG8o6uuQafLV0we
         x6NhuLqk2fsoYsFblEcyf5vQEULwuRckouccpXjbbIhqHw5Ybp9YxQ7tog/EarMvR3Nt
         7MVRbpc/D3oMctX7CACSqZXZNB4atbmhX+liuvygt8kLQzK20R0GeGdnC6JZGH43/70K
         UkNh453BBsO623u1gyzH+u8hir542BN1bcWpdSLE8SzAt3nn3MPe+f9THW7CZr1oZcKe
         SCTA==
X-Forwarded-Encrypted: i=1; AL+hErFI3JbdZL9hx1+amUwp2hrJd7hk7NyqyS35yhk2g13o2mkXBczH4uNd5519KzwmnKp4VPZ8RB/NPLYu@vger.kernel.org
X-Gm-Message-State: AB4q+uEaA48Tw0UOMzR/8nVnM0ytj7TDb15ImxCcqT+Cvj6krIxzVKHU
	OEWiLKKQtTWvxxZNjS/RS0kK8uB6B5UExtHMNE7AzxtF1ofu+4I9IOUyju85L2H/KEq8JiWTw3U
	AjSqwO0x6OQ==
X-Received: from dybml48.prod.google.com ([2002:a05:7301:1530:b0:387:f63:1a9e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6da2:b0:386:b826:3f9
 with SMTP id 5a478bee46e88-38a7259ef93mr951542eec.7.1797486781019; Wed, 16
 Dec 2026 21:53:01 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:20 -0800
In-Reply-To: <20261217055226.1748829-1-irogers@google.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217055226.1748829-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217055226.1748829-6-irogers@google.com>
Subject: [RFC PATCH v3 05/11] tools/unwind: Add standalone libLLVM unwind
 verifier (verify_unwind)
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, pjw@kernel.org, palmer@dabbelt.com, 
	hca@linux.ibm.com, gor@linux.ibm.com, linux-s390@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	llvm@lists.linux.dev, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add an optional standalone host verification tool
(tools/unwind/verify_unwind, built via `make -C tools/unwind` or
`make -C tools unwind` when HOSTCXX can compile and link against
libLLVM 21+ headers and libraries, and gracefully skipped otherwise)
linked directly against kernel/unwind/dwarf_cfi.c.

This initial commit implements the CLI harness, host VMA and kmem buffer
wrappers (dwarf_cfi_host.c), host-architecture include selection via
tools/scripts/Makefile.arch, and Oracle 1 (verifyOracle1Dwarf()), which
evaluates libLLVM's full reference DWARFUnwindTable
(llvm::dwarf::createUnwindTable) and verifies exact agreement with both
dwarf_cfi_unwind_user_eh_frame_hdr() and dwarf_cfi_unwind_eh_frame_hdr()
at every FDE start, row-transition boundary (pc - 1 and pc), and end PC,
including indirect CFA expressions with trailing DW_OP_plus_uconst
addends (cfa_deref_off).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/Makefile                 |  13 +-
 tools/unwind/.gitignore        |   2 +
 tools/unwind/Makefile          | 118 ++++++
 tools/unwind/dwarf_cfi_host.c  |  94 +++++
 tools/unwind/dwarf_cfi_host.h  |  41 ++
 tools/unwind/verify_unwind.cpp | 738 +++++++++++++++++++++++++++++++++
 tools/unwind/verify_unwind.hpp | 105 +++++
 7 files changed, 1105 insertions(+), 6 deletions(-)
 create mode 100644 tools/unwind/.gitignore
 create mode 100644 tools/unwind/Makefile
 create mode 100644 tools/unwind/dwarf_cfi_host.c
 create mode 100644 tools/unwind/dwarf_cfi_host.h
 create mode 100644 tools/unwind/verify_unwind.cpp
 create mode 100644 tools/unwind/verify_unwind.hpp

diff --git a/tools/Makefile b/tools/Makefile
index cb40961a740f..5ba23c6dc6b4 100644
--- a/tools/Makefile
+++ b/tools/Makefile
@@ -37,6 +37,7 @@ help:
 	@echo '  thermal                - thermal library'
 	@echo '  tracing                - misc tracing tools'
 	@echo '  turbostat              - Intel CPU idle stats and freq reporting tool'
+	@echo '  unwind                 - static unwind table verifier (DWARF CFI / ORC)'
 	@echo '  usb                    - USB testing tools'
 	@echo '  virtio                 - vhost test module'
 	@echo '  mm                     - misc mm tools'
@@ -70,7 +71,7 @@ acpi: FORCE
 cpupower: FORCE
 	$(call descend,power/$@)
 
-counter dma firewire hv guest bootconfig spi usb virtio mm bpf iio gpio objtool leds wmi firmware debugging tracing: FORCE
+counter dma firewire hv guest bootconfig spi usb virtio mm bpf iio gpio objtool leds wmi firmware debugging tracing unwind: FORCE
 	$(call descend,$@)
 
 bpf/%: FORCE
@@ -127,7 +128,7 @@ all: acpi counter cpupower dma gpio hv firewire \
 		perf selftests bootconfig spi turbostat usb \
 		virtio mm bpf x86_energy_perf_policy \
 		tmon freefall iio objtool kvm_stat wmi \
-		debugging tracing thermal thermometer thermal-engine ynl
+		debugging tracing thermal thermometer thermal-engine unwind ynl
 
 acpi_install:
 	$(call descend,power/$(@:_install=),install)
@@ -135,7 +136,7 @@ acpi_install:
 cpupower_install:
 	$(call descend,power/$(@:_install=),install)
 
-counter_install dma_install firewire_install gpio_install hv_install iio_install perf_install bootconfig_install spi_install usb_install virtio_install mm_install bpf_install objtool_install wmi_install debugging_install tracing_install:
+counter_install dma_install firewire_install gpio_install hv_install iio_install perf_install bootconfig_install spi_install usb_install virtio_install mm_install bpf_install objtool_install wmi_install debugging_install tracing_install unwind_install:
 	$(call descend,$(@:_install=),install)
 
 selftests_install:
@@ -171,7 +172,7 @@ install: acpi_install counter_install cpupower_install dma_install gpio_install
 		virtio_install mm_install bpf_install x86_energy_perf_policy_install \
 		tmon_install freefall_install objtool_install kvm_stat_install \
 		wmi_install debugging_install intel-speed-select_install \
-		tracing_install thermometer_install thermal-engine_install ynl_install
+		tracing_install thermometer_install thermal-engine_install unwind_install ynl_install
 
 acpi_clean:
 	$(call descend,power/acpi,clean)
@@ -179,7 +180,7 @@ acpi_clean:
 cpupower_clean:
 	$(call descend,power/cpupower,clean)
 
-counter_clean dma_clean hv_clean firewire_clean bootconfig_clean spi_clean usb_clean virtio_clean mm_clean wmi_clean bpf_clean iio_clean gpio_clean objtool_clean leds_clean firmware_clean debugging_clean tracing_clean:
+counter_clean dma_clean hv_clean firewire_clean bootconfig_clean spi_clean usb_clean virtio_clean mm_clean wmi_clean bpf_clean iio_clean gpio_clean objtool_clean leds_clean firmware_clean debugging_clean tracing_clean unwind_clean:
 	$(call descend,$(@:_clean=),clean)
 
 libapi_clean:
@@ -231,6 +232,6 @@ clean: acpi_clean counter_clean cpupower_clean dma_clean hv_clean firewire_clean
 		freefall_clean build_clean libbpf_clean libsubcmd_clean \
 		gpio_clean objtool_clean leds_clean wmi_clean firmware_clean debugging_clean \
 		intel-speed-select_clean tracing_clean thermal_clean thermometer_clean thermal-engine_clean \
-		sched_ext_clean ynl_clean
+		sched_ext_clean unwind_clean ynl_clean
 
 .PHONY: FORCE
diff --git a/tools/unwind/.gitignore b/tools/unwind/.gitignore
new file mode 100644
index 000000000000..ed753a2018ac
--- /dev/null
+++ b/tools/unwind/.gitignore
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only OR MIT
+verify_unwind
diff --git a/tools/unwind/Makefile b/tools/unwind/Makefile
new file mode 100644
index 000000000000..923bb31f358b
--- /dev/null
+++ b/tools/unwind/Makefile
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: GPL-2.0-only OR MIT
+include ../scripts/Makefile.include
+include ../scripts/Makefile.arch
+
+bindir ?= /usr/bin
+
+ifeq ($(srctree),)
+srctree := $(patsubst %/,%,$(dir $(CURDIR)))
+srctree := $(patsubst %/,%,$(dir $(srctree)))
+endif
+
+ifneq ($(LLVM),)
+  $(call allow-override,HOSTCXX,$(LLVM_PREFIX)clang++$(LLVM_SUFFIX))
+else
+  $(call allow-override,HOSTCXX,g++)
+endif
+
+# Auto-discover versioned llvm-config (LLVM 21+ provides DWARFUnwindTable.h)
+# when the default unversioned binary is absent.
+ifeq ($(shell command -v $(firstword $(LLVM_CONFIG)) >/dev/null 2>&1 && echo y),)
+  LLVM_CONFIG_CANDIDATES := llvm-config-22 llvm-config-21
+  FOUND_LLVM_CONFIG := $(firstword $(foreach c,$(LLVM_CONFIG_CANDIDATES), \
+			 $(if $(shell command -v $(c) >/dev/null 2>&1 && echo y),$(c))))
+  ifneq ($(FOUND_LLVM_CONFIG),)
+    LLVM_CONFIG := $(FOUND_LLVM_CONFIG)
+  endif
+endif
+
+check_feat := 1
+NON_CHECK_FEAT_TARGETS := clean
+ifdef MAKECMDGOALS
+ifeq ($(filter-out $(NON_CHECK_FEAT_TARGETS),$(MAKECMDGOALS)),)
+  check_feat := 0
+endif
+endif
+ifeq ($(SKIP_LLVM),1)
+  check_feat := 0
+endif
+
+LLVM_COMPONENTS := debuginfodwarf object mc mcdisassembler all-targets support
+
+ifeq ($(check_feat),1)
+  LLVM_INCDIR := $(shell $(LLVM_CONFIG) --includedir 2>/dev/null)
+  ifneq ($(wildcard $(LLVM_INCDIR)/llvm/DebugInfo/DWARF/LowLevel/DWARFUnwindTable.h),)
+    LLVM_CXXFLAGS := $(filter-out -D_GNU_SOURCE -std=%,$(shell $(LLVM_CONFIG) --cxxflags 2>/dev/null))
+    LLVM_LDFLAGS  := $(shell $(LLVM_CONFIG) --ldflags 2>/dev/null)
+    LLVM_LIBS     := $(shell $(LLVM_CONFIG) --link-shared --libs $(LLVM_COMPONENTS) 2>/dev/null)
+    ifeq ($(LLVM_LIBS),)
+      LLVM_LIBS   := $(shell $(LLVM_CONFIG) --libs $(LLVM_COMPONENTS) 2>/dev/null) \
+		     $(shell $(LLVM_CONFIG) --system-libs $(LLVM_COMPONENTS) 2>/dev/null)
+    endif
+    ifneq ($(LLVM_LIBS),)
+      # Verify HOSTCXX is present and can compile and link against libLLVM 21+.
+      HAS_LIBLLVM := $(shell tmp=$$(mktemp) && \
+		       printf '#include <llvm/DebugInfo/DWARF/DWARFContext.h>\n#include <llvm/DebugInfo/DWARF/LowLevel/DWARFUnwindTable.h>\n#include <llvm/Support/TargetSelect.h>\nint main(void) { llvm::InitializeAllTargetInfos(); return 0; }\n' | \
+		       $(HOSTCXX) -x c++ - -std=gnu++20 $(LLVM_CXXFLAGS) $(LLVM_LDFLAGS) $(LLVM_LIBS) -o "$$tmp" >/dev/null 2>&1 && \
+		       echo 1; rm -f "$$tmp")
+    endif
+  endif
+endif
+
+TOOLS_INCLUDES := -I$(srctree)/tools/include -I$(srctree)/tools/include/uapi \
+		  -I$(srctree)/tools/arch/$(HOSTARCH)/include
+
+HOSTCC_NO_CLANG := $(shell if command -v $(firstword $(HOSTCC)) >/dev/null 2>&1; then $(HOSTCC) -dM -E -x c /dev/null; fi | grep -Fq "__clang__"; echo $$?)
+
+SHIM_CFLAGS := -O2 -g -Wall -Wextra -Wno-unused-parameter $(TOOLS_INCLUDES)
+ifeq ($(HOSTCC_NO_CLANG),1)
+  SHIM_CFLAGS += -Wno-maybe-uninitialized
+endif
+
+VERIFY_CXXFLAGS := -O2 -g -Wall -Wextra -std=gnu++20 $(LLVM_CXXFLAGS) \
+	-I$(CURDIR) $(TOOLS_INCLUDES) $(CXXFLAGS)
+VERIFY_LDFLAGS  := $(LLVM_LDFLAGS) $(LDFLAGS)
+
+KERNEL_CFI_DEPS := $(srctree)/kernel/unwind/dwarf_cfi.c \
+		   $(srctree)/tools/include/linux/unwind_dwarf_cfi.h
+
+ifneq ($(silent),1)
+  ifneq ($(V),1)
+    QUIET_CXX = @echo '  CXX     '$@;
+  endif
+endif
+
+VERIFY_OBJS := $(OUTPUT)dwarf_cfi_host.o \
+		 $(OUTPUT)verify_unwind.o
+
+ifeq ($(HAS_LIBLLVM),1)
+all: $(OUTPUT)verify_unwind
+else
+all:
+ifeq ($(REQUIRE_LLVM),1)
+	$(error libLLVM 21+ development headers/libraries not found or HOSTCXX cannot link them (LLVM_CONFIG=$(LLVM_CONFIG), HOSTCXX=$(HOSTCXX)))
+else
+	@echo "  SKIP    verify_unwind (libLLVM 21+ dev files or HOSTCXX not usable; set LLVM_CONFIG=...)"
+endif
+endif
+
+$(OUTPUT)dwarf_cfi_host.o: dwarf_cfi_host.c dwarf_cfi_host.h $(KERNEL_CFI_DEPS)
+	$(QUIET_CC)$(HOSTCC) $(SHIM_CFLAGS) -c $< -o $@
+
+$(OUTPUT)%.o: %.cpp $(wildcard *.hpp) dwarf_cfi_host.h $(KERNEL_CFI_DEPS)
+	$(QUIET_CXX)$(HOSTCXX) $(VERIFY_CXXFLAGS) -c $< -o $@
+
+$(OUTPUT)verify_unwind: $(VERIFY_OBJS)
+	$(QUIET_LINK)$(HOSTCXX) $(VERIFY_CXXFLAGS) $(VERIFY_OBJS) \
+		-o $@ $(VERIFY_LDFLAGS) $(LLVM_LIBS)
+
+install: all
+	@if [ -x "$(OUTPUT)verify_unwind" ]; then \
+		install -d -m 755 $(DESTDIR)$(bindir); \
+		install $(OUTPUT)verify_unwind $(DESTDIR)$(bindir); \
+	fi
+
+clean:
+	$(RM) -r $(OUTPUT)*.o $(OUTPUT)verify_unwind
+
+.PHONY: all install clean
diff --git a/tools/unwind/dwarf_cfi_host.c b/tools/unwind/dwarf_cfi_host.c
new file mode 100644
index 000000000000..abcda641a14d
--- /dev/null
+++ b/tools/unwind/dwarf_cfi_host.c
@@ -0,0 +1,94 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Host userspace wrapper compiling kernel/unwind/dwarf_cfi.c verbatim against
+ * tools/include/ headers so verify_unwind exercises the exact kernel Minimal
+ * DWARF CFI interpreter on both the 128-byte windowed user stream path and the
+ * direct kmem noinstr path.
+ */
+
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdint.h>
+#include <string.h>
+#include <linux/align.h>
+
+#include "dwarf_cfi_host.h"
+
+static const struct host_vma_seg *g_segs;
+static size_t g_nsegs;
+
+void host_set_vma_segs(const struct host_vma_seg *segs, size_t nsegs)
+{
+	g_segs = segs;
+	g_nsegs = nsegs;
+}
+
+static unsigned long host_copy_from_vma(void *to, const void *from_ptr,
+					unsigned long n)
+{
+	unsigned long addr = (unsigned long)from_ptr;
+	unsigned char *dst = to;
+
+	while (n > 0) {
+		bool found = false;
+		size_t i;
+
+		for (i = 0; i < g_nsegs; i++) {
+			unsigned long start = g_segs[i].vma;
+
+			if (addr >= start && (addr - start) < g_segs[i].size) {
+				unsigned long off = addr - start;
+				unsigned long avail = g_segs[i].size - off;
+				unsigned long chunk = n < avail ? n : avail;
+
+				memcpy(dst, g_segs[i].data + off, chunk);
+				dst += chunk;
+				addr += chunk;
+				n -= chunk;
+				found = true;
+				break;
+			}
+		}
+		if (!found)
+			return n;
+	}
+	return 0;
+}
+
+/*
+ * In userspace, <linux/limits.h> resolves to the UAPI header rather than
+ * kernel-internal include/linux/limits.h, and tools/include/linux/kernel.h
+ * avoids defining fixed-width integer bounds globally because other tools/
+ * targets define their own U8_MAX/U32_MAX macros.
+ */
+#ifndef U8_MAX
+#define U8_MAX		((u8)~0U)
+#endif
+#ifndef U32_MAX
+#define U32_MAX		((u32)~0U)
+#endif
+#ifndef S32_MAX
+#define S32_MAX		((s32)(U32_MAX >> 1))
+#endif
+#ifndef S32_MIN
+#define S32_MIN		((s32)(-S32_MAX - 1))
+#endif
+#ifndef noinstr
+#define noinstr
+#endif
+static inline bool user_read_access_begin(const void *ptr, size_t len)
+{
+	(void)ptr;
+	(void)len;
+	return true;
+}
+
+#define copy_from_user(to, from, n) host_copy_from_vma(to, from, n)
+#define user_read_access_end() do { } while (0)
+#define unsafe_get_user(x, ptr, label)					\
+do {									\
+	if (host_copy_from_vma(&(x), (ptr), sizeof(x)))			\
+		goto label;						\
+} while (0)
+
+#include "../../kernel/unwind/dwarf_cfi.c"
diff --git a/tools/unwind/dwarf_cfi_host.h b/tools/unwind/dwarf_cfi_host.h
new file mode 100644
index 000000000000..55676bc880b1
--- /dev/null
+++ b/tools/unwind/dwarf_cfi_host.h
@@ -0,0 +1,41 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_UNWIND_DWARF_CFI_HOST_H
+#define _TOOLS_UNWIND_DWARF_CFI_HOST_H
+
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdint.h>
+
+/*
+ * Note: In C++ files using LLVM headers, include this header AFTER <llvm/...>
+ * headers because tools/include/linux/types.h defines macros such as
+ * __must_check, __cold, __force, __user, and __bitwise.
+ */
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+#ifndef CONFIG_UNWIND_DWARF_CFI
+#define CONFIG_UNWIND_DWARF_CFI 1
+#endif
+#include <linux/unwind_dwarf_cfi.h>
+
+/**
+ * struct host_vma_seg - Simulated user VMA backing range for host CFI testing
+ * @vma: Starting virtual address of the ELF section/segment.
+ * @size: Length in bytes of the backing buffer @data.
+ * @data: Pointer to in-memory ELF section contents on the host.
+ */
+struct host_vma_seg {
+	unsigned long vma;
+	size_t size;
+	const uint8_t *data;
+};
+
+void host_set_vma_segs(const struct host_vma_seg *segs, size_t nsegs);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* _TOOLS_UNWIND_DWARF_CFI_HOST_H */
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
new file mode 100644
index 000000000000..cf6d59036dfb
--- /dev/null
+++ b/tools/unwind/verify_unwind.cpp
@@ -0,0 +1,738 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Standalone Multi-Architecture Unwind Table Verifier using libLLVM.
+ *
+ * Entry point and Oracle 1 (libLLVM reference DWARFUnwindTable vs. kernel
+ * Minimal DWARF interpreter across both user-stream and kmem paths).
+ */
+
+#pragma GCC diagnostic push
+#pragma GCC diagnostic ignored "-Wunused-parameter"
+#include "llvm/ADT/SmallVector.h"
+#include "llvm/BinaryFormat/Dwarf.h"
+#include "llvm/BinaryFormat/ELF.h"
+#include "llvm/DebugInfo/DWARF/DWARFContext.h"
+#include "llvm/DebugInfo/DWARF/DWARFDebugFrame.h"
+#include "llvm/DebugInfo/DWARF/LowLevel/DWARFExpression.h"
+#include "llvm/DebugInfo/DWARF/LowLevel/DWARFUnwindTable.h"
+#include "llvm/Object/ELFObjectFile.h"
+#include "llvm/Object/ObjectFile.h"
+#include "llvm/Support/InitLLVM.h"
+#include "llvm/Support/MemoryBuffer.h"
+#include "llvm/Support/TargetSelect.h"
+#include "llvm/Support/raw_ostream.h"
+#pragma GCC diagnostic pop
+
+#include "verify_unwind.hpp"
+
+#include <algorithm>
+#include <cerrno>
+#include <cinttypes>
+#include <cstdint>
+#include <cstdio>
+#include <cstdlib>
+#include <cstring>
+#include <memory>
+
+using namespace llvm;
+using namespace llvm::object;
+
+/**
+ * getArchSpec() - Populate target architecture metadata from an ELF ObjectFile
+ * @Obj: Parsed LLVM ObjectFile under inspection.
+ * @Out: Output &struct ArchSpec populated on success.
+ *
+ * Return: true if @Obj targets a supported architecture (x86_64, aarch64, or
+ * riscv64); false otherwise.
+ */
+static bool getArchSpec(const ObjectFile &Obj, ArchSpec &Out)
+{
+	auto A = Obj.getArch();
+	if (A == Triple::x86_64) {
+		Out = {Triple::x86_64, "x86_64-unknown-linux-gnu", "",
+		       {0, 8, 7, 6, 16}, 8, true};
+		return true;
+	}
+	if (A == Triple::aarch64) {
+		Out = {Triple::aarch64, "aarch64-unknown-linux-gnu",
+		       "+all", {0, 8, 31, 29, 30}, 0, false};
+		return true;
+	}
+	if (A == Triple::riscv64) {
+		Out = {Triple::riscv64, "riscv64-unknown-linux-gnu",
+		       "+m,+a,+f,+d,+c,+zicsr,+zifencei",
+		       {0, 8, 2, 8, 1}, 0, false};
+		return true;
+	}
+	return false;
+}
+
+/**
+ * rowsEqual() - Compare two evaluated Minimal DWARF unwind rows for equality
+ */
+bool rowsEqual(const dwarf_cfi_row &a, const dwarf_cfi_row &b)
+{
+	if (a.cfa_rule != b.cfa_rule || a.cfa_off != b.cfa_off ||
+	    a.cfa_deref_off != b.cfa_deref_off ||
+	    a.sp_rule != b.sp_rule || a.fp_rule != b.fp_rule ||
+	    a.ra_rule != b.ra_rule || a.signal != b.signal ||
+	    a.ra_signed != b.ra_signed)
+		return false;
+	if (a.cfa_rule == DWARF_CFI_CFA_REGISTER && a.cfa_reg != b.cfa_reg)
+		return false;
+	if ((a.sp_rule == DWARF_CFI_RULE_OFFSET ||
+	     a.sp_rule == DWARF_CFI_RULE_FP_OFFSET ||
+	     a.sp_rule == DWARF_CFI_RULE_SP_OFFSET ||
+	     a.sp_rule == DWARF_CFI_RULE_VAL_OFFSET) &&
+	    a.sp_off != b.sp_off)
+		return false;
+	if (a.sp_rule == DWARF_CFI_RULE_REGISTER && a.sp_reg != b.sp_reg)
+		return false;
+	if ((a.fp_rule == DWARF_CFI_RULE_OFFSET ||
+	     a.fp_rule == DWARF_CFI_RULE_FP_OFFSET ||
+	     a.fp_rule == DWARF_CFI_RULE_SP_OFFSET) &&
+	    a.fp_off != b.fp_off)
+		return false;
+	if (a.fp_rule == DWARF_CFI_RULE_REGISTER && a.fp_reg != b.fp_reg)
+		return false;
+	if ((a.ra_rule == DWARF_CFI_RULE_OFFSET ||
+	     a.ra_rule == DWARF_CFI_RULE_SP_OFFSET) &&
+	    a.ra_off != b.ra_off)
+		return false;
+	if (a.ra_rule == DWARF_CFI_RULE_REGISTER && a.ra_reg != b.ra_reg)
+		return false;
+	return true;
+}
+
+static std::string formatRow(const dwarf_cfi_row &r)
+{
+	char buf[160];
+
+	snprintf(buf, sizeof(buf),
+		 "cfa=%u(r%u):%d+%d sp=%u(r%u):%d fp=%u(r%u):%d ra=%u(r%u):%d sig=%d pac=%d",
+		 r.cfa_rule, r.cfa_reg, r.cfa_off, r.cfa_deref_off, r.sp_rule,
+		 r.sp_reg, r.sp_off, r.fp_rule, r.fp_reg, r.fp_off, r.ra_rule,
+		 r.ra_reg, r.ra_off, (int)r.signal, (int)r.ra_signed);
+	return buf;
+}
+
+void recordIssue(VerifyStats &st, const VerifyOptions &opts,
+		 const std::string &reason, const std::string &detail)
+{
+	uint64_t cnt = ++st.mismatch_reasons[reason];
+	if (cnt <= opts.max_samples &&
+	    st.sample_issues.size() < opts.max_samples * 8)
+		st.sample_issues.push_back("[" + reason + "] " + detail);
+}
+
+ArrayRef<uint8_t> findExecBytes(const std::vector<ExecSec> &exec_secs,
+				uint64_t addr, uint64_t len)
+{
+	for (const auto &es : exec_secs) {
+		if (addr >= es.vma && len <= es.bytes.size() &&
+		    (addr - es.vma) <= es.bytes.size() - len) {
+			const uint8_t *p =
+				reinterpret_cast<const uint8_t *>(es.bytes.data()) +
+				(addr - es.vma);
+			return ArrayRef<uint8_t>(p, len);
+		}
+	}
+	return {};
+}
+
+/**
+ * llvmRowToMinimal() - Convert an LLVM reference UnwindRow to Minimal DWARF
+ */
+static bool llvmRowToMinimal(const dwarf::UnwindRow &UR, const dwarf::CIE *Cie,
+			     const dwarf_cfi_arch &arch, dwarf_cfi_row &out)
+{
+	memset(&out, 0, sizeof(out));
+	out.signal = Cie && Cie->getAugmentationString().contains('S');
+
+	if (arch.ra_reg == 30) {
+		if (auto Loc = UR.getRegisterLocations().getRegisterLocation(34)) {
+			if (Loc->getLocation() == dwarf::UnwindLocation::Constant)
+				out.ra_signed = (Loc->getConstant() != 0);
+		}
+	}
+
+	const auto &CFA = UR.getCFAValue();
+	if (CFA.getLocation() == dwarf::UnwindLocation::RegPlusOffset &&
+	    !CFA.getDereference()) {
+		uint32_t r = CFA.getRegister();
+		if (r > 255)
+			return false;
+		if (r == arch.sp_reg)
+			out.cfa_rule = DWARF_CFI_CFA_SP;
+		else if (r == arch.fp_reg)
+			out.cfa_rule = DWARF_CFI_CFA_FP;
+		else
+			out.cfa_rule = DWARF_CFI_CFA_REGISTER;
+		out.cfa_reg = (uint8_t)r;
+		out.cfa_off = CFA.getOffset();
+	} else if (CFA.getLocation() == dwarf::UnwindLocation::DWARFExpr) {
+		auto ExprOpt = CFA.getDWARFExpressionBytes();
+		if (!ExprOpt)
+			return false;
+		SmallVector<DWARFExpression::Operation, 4> Ops;
+		for (auto &Op : *ExprOpt) {
+			if (Op.isError())
+				return false;
+			Ops.push_back(Op);
+		}
+		if (arch.fp_reg > 31 || arch.sp_reg > 31)
+			return false;
+		uint8_t breg_fp = dwarf::DW_OP_breg0 + arch.fp_reg;
+		uint8_t breg_sp = dwarf::DW_OP_breg0 + arch.sp_reg;
+		if (CFA.getDereference() && Ops.size() == 1 &&
+		    (Ops[0].getCode() == breg_fp ||
+		     Ops[0].getCode() == breg_sp)) {
+			int64_t raw_off = (int64_t)Ops[0].getRawOperand(0);
+			if (raw_off < INT32_MIN || raw_off > INT32_MAX)
+				return false;
+			out.cfa_rule = (Ops[0].getCode() == breg_fp)
+					   ? DWARF_CFI_CFA_FP_INDIRECT
+					   : DWARF_CFI_CFA_SP_INDIRECT;
+			out.cfa_off = (int32_t)raw_off;
+		} else if (!CFA.getDereference() &&
+			   (Ops.size() == 2 ||
+			    (Ops.size() == 3 &&
+			     Ops[2].getCode() == dwarf::DW_OP_plus_uconst)) &&
+			   (Ops[0].getCode() == breg_fp ||
+			    Ops[0].getCode() == breg_sp) &&
+			   Ops[1].getCode() == dwarf::DW_OP_deref) {
+			int64_t raw_off = (int64_t)Ops[0].getRawOperand(0);
+			uint64_t raw_add = (Ops.size() == 3)
+						   ? Ops[2].getRawOperand(0)
+						   : 0;
+			if (raw_off < INT32_MIN || raw_off > INT32_MAX ||
+			    raw_add > INT32_MAX)
+				return false;
+			out.cfa_rule = (Ops[0].getCode() == breg_fp)
+					   ? DWARF_CFI_CFA_FP_INDIRECT
+					   : DWARF_CFI_CFA_SP_INDIRECT;
+			out.cfa_off = (int32_t)raw_off;
+			out.cfa_deref_off = (int32_t)raw_add;
+		} else {
+			return false;
+		}
+	} else {
+		return false;
+	}
+
+	auto mapRegRule = [&](uint32_t reg, uint8_t &rule, uint8_t &reg_out,
+			      int32_t &off, bool is_sp, bool is_ra) -> bool {
+		auto setDefault = [&]() {
+			if (is_sp && arch.sp_off) {
+				rule = DWARF_CFI_RULE_VAL_OFFSET;
+				reg_out = 0;
+				off = arch.sp_off;
+			} else if (is_ra && reg != arch.ra_reg) {
+				rule = DWARF_CFI_RULE_REGISTER;
+				reg_out = (uint8_t)reg;
+				off = 0;
+			} else {
+				rule = DWARF_CFI_RULE_SAME;
+				reg_out = 0;
+				off = 0;
+			}
+		};
+		auto LocOpt = UR.getRegisterLocations().getRegisterLocation(reg);
+		if (!LocOpt) {
+			setDefault();
+			return true;
+		}
+		const auto &L = *LocOpt;
+		switch (L.getLocation()) {
+		case dwarf::UnwindLocation::Unspecified:
+			setDefault();
+			return true;
+		case dwarf::UnwindLocation::Same:
+			if (is_sp) {
+				rule = DWARF_CFI_RULE_REGISTER;
+				reg_out = arch.sp_reg;
+				off = 0;
+				return true;
+			}
+			if (is_ra && reg != arch.ra_reg) {
+				rule = DWARF_CFI_RULE_REGISTER;
+				reg_out = (uint8_t)reg;
+				off = 0;
+				return true;
+			}
+			rule = DWARF_CFI_RULE_SAME;
+			reg_out = 0;
+			off = 0;
+			return true;
+		case dwarf::UnwindLocation::Undefined:
+			rule = DWARF_CFI_RULE_UNDEFINED;
+			reg_out = 0;
+			off = 0;
+			return true;
+		case dwarf::UnwindLocation::CFAPlusOffset:
+			reg_out = 0;
+			if (L.getDereference()) {
+				rule = DWARF_CFI_RULE_OFFSET;
+				off = L.getOffset();
+				return true;
+			}
+			if (is_sp) {
+				rule = DWARF_CFI_RULE_VAL_OFFSET;
+				off = L.getOffset();
+				return true;
+			}
+			return false;
+		case dwarf::UnwindLocation::RegPlusOffset:
+			if (!L.getDereference() && L.getOffset() == 0 &&
+			    L.getRegister() <= 255) {
+				rule = DWARF_CFI_RULE_REGISTER;
+				reg_out = (uint8_t)L.getRegister();
+				off = 0;
+				return true;
+			}
+			return false;
+		case dwarf::UnwindLocation::DWARFExpr: {
+			if (!L.getDereference())
+				return false;
+			auto ExprOpt = L.getDWARFExpressionBytes();
+			if (!ExprOpt)
+				return false;
+			SmallVector<DWARFExpression::Operation, 4> Ops;
+			for (auto &Op : *ExprOpt) {
+				if (Op.isError())
+					return false;
+				Ops.push_back(Op);
+			}
+			if (arch.fp_reg > 31 || arch.sp_reg > 31)
+				return false;
+			uint8_t breg_fp = dwarf::DW_OP_breg0 + arch.fp_reg;
+			uint8_t breg_sp = dwarf::DW_OP_breg0 + arch.sp_reg;
+			if (Ops.size() == 1 &&
+			    (Ops[0].getCode() == breg_fp ||
+			     Ops[0].getCode() == breg_sp)) {
+				int64_t raw_off =
+					(int64_t)Ops[0].getRawOperand(0);
+				if (raw_off < INT32_MIN || raw_off > INT32_MAX)
+					return false;
+				int32_t o = (int32_t)raw_off;
+				if (is_ra && Ops[0].getCode() != breg_sp)
+					return false;
+				if (is_sp &&
+				    (Ops[0].getCode() != breg_sp ||
+				     out.cfa_rule != DWARF_CFI_CFA_SP_INDIRECT ||
+				     out.cfa_deref_off != 0 ||
+				     o != out.cfa_off))
+					return false;
+				rule = (Ops[0].getCode() == breg_fp)
+					   ? DWARF_CFI_RULE_FP_OFFSET
+					   : DWARF_CFI_RULE_SP_OFFSET;
+				reg_out = 0;
+				off = o;
+				return true;
+			}
+			return false;
+		}
+		default:
+			return false;
+		}
+	};
+
+	uint32_t ra_col = Cie ? (uint32_t)Cie->getReturnAddressRegister()
+			      : arch.ra_reg;
+	if (ra_col > 255 || ra_col == arch.sp_reg || ra_col == arch.fp_reg)
+		return false;
+	if (!mapRegRule(arch.fp_reg, out.fp_rule, out.fp_reg, out.fp_off,
+			false, false))
+		return false;
+	if (!mapRegRule(ra_col, out.ra_rule, out.ra_reg, out.ra_off,
+			false, true))
+		return false;
+	if (!mapRegRule(arch.sp_reg, out.sp_rule, out.sp_reg, out.sp_off,
+			true, false))
+		return false;
+
+	return true;
+}
+
+static bool isRelativeEhEncoding(uint8_t enc)
+{
+	if (enc == dwarf::DW_EH_PE_omit)
+		return true;
+	uint8_t adj = enc & 0x70;
+	return adj == dwarf::DW_EH_PE_pcrel || adj == dwarf::DW_EH_PE_datarel;
+}
+
+/**
+ * verifyOracle1Dwarf() - Cross-check libLLVM DWARFUnwindTable vs. dwarf_cfi.c
+ */
+static int verifyOracle1Dwarf(const ObjectFile &Obj, const ArchSpec &AS,
+			      uint64_t eh_hdr_vma, StringRef eh_hdr_bytes,
+			      uint64_t min_eh_vma, bool can_test_kmem,
+			      const std::vector<uint8_t> &kmem_arena,
+			      const uint8_t *kmem_hdr,
+			      const uint8_t *kmem_eh_start,
+			      const uint8_t *kmem_eh_end,
+			      const VerifyOptions &opts, VerifyStats &st,
+			      std::vector<FDERange> &fde_ranges)
+{
+	st.has_eh = true;
+	std::unique_ptr<DWARFContext> DCtx = DWARFContext::create(Obj);
+	auto EHOrErr = DCtx->getEHFrame();
+	if (!EHOrErr) {
+		consumeError(EHOrErr.takeError());
+		return 1;
+	}
+	const DWARFDebugFrame *EH = *EHOrErr;
+
+	for (const dwarf::FrameEntry &FE : EH->entries()) {
+		const auto *Fde = dyn_cast<dwarf::FDE>(&FE);
+		if (!Fde || Fde->getAddressRange() == 0)
+			continue;
+		st.fdes_total++;
+
+		uint64_t fstart = Fde->getInitialLocation();
+		uint64_t flen = Fde->getAddressRange();
+		if (fstart > UINT64_MAX - flen) {
+			st.fdes_outside_minimal++;
+			continue;
+		}
+		uint64_t fend = fstart + flen;
+
+		auto UTOrErr = dwarf::createUnwindTable(Fde);
+		if (!UTOrErr) {
+			consumeError(UTOrErr.takeError());
+			st.fdes_outside_minimal++;
+			fde_ranges.push_back({fstart, fend, false, false});
+			continue;
+		}
+		const dwarf::UnwindTable &UT = *UTOrErr;
+		if (UT.size() == 0) {
+			st.fdes_outside_minimal++;
+			fde_ranges.push_back({fstart, fend, false, false});
+			continue;
+		}
+
+		bool all_rows_minimal = true;
+		std::vector<std::pair<uint64_t, dwarf_cfi_row>> exp_rows;
+		exp_rows.reserve(UT.size());
+		for (size_t i = 0; i < UT.size(); i++) {
+			dwarf_cfi_row mr;
+			if (!llvmRowToMinimal(UT[i], Fde->getLinkedCIE(),
+					      AS.karch, mr)) {
+				all_rows_minimal = false;
+				break;
+			}
+			exp_rows.push_back({UT[i].getAddress(), mr});
+		}
+
+		if (!all_rows_minimal) {
+			st.fdes_outside_minimal++;
+			fde_ranges.push_back({fstart, fend, false, false});
+			continue;
+		}
+		st.fdes_minimal_supported++;
+		const dwarf::CIE *Cie = Fde->getLinkedCIE();
+		bool is_sig = Cie && Cie->getAugmentationString().contains('S');
+		bool fde_rel = Cie &&
+			       isRelativeEhEncoding(Cie->getFDEPointerEncoding());
+		fde_ranges.push_back({fstart, fend, true, is_sig});
+
+		SmallVector<uint64_t, 16> check_pcs;
+		check_pcs.push_back(fstart);
+		for (auto &pr : exp_rows) {
+			if (pr.first >= fstart && pr.first < fend) {
+				if (pr.first > fstart)
+					check_pcs.push_back(pr.first - 1);
+				check_pcs.push_back(pr.first);
+			}
+		}
+		check_pcs.push_back(fend - 1);
+		std::sort(check_pcs.begin(), check_pcs.end());
+		check_pcs.erase(std::unique(check_pcs.begin(), check_pcs.end()),
+				check_pcs.end());
+
+		for (uint64_t pc : check_pcs) {
+			const dwarf_cfi_row *exp = &exp_rows[0].second;
+			for (auto &pr : exp_rows) {
+				if (pr.first <= pc)
+					exp = &pr.second;
+				else
+					break;
+			}
+
+			dwarf_cfi_row krow_user{};
+			int err_u = dwarf_cfi_unwind_user_eh_frame_hdr(
+				(unsigned long)eh_hdr_vma, eh_hdr_bytes.size(),
+				(unsigned long)pc, &AS.karch, &krow_user);
+			st.fde_pc_checks++;
+
+			if (err_u != 0 || !rowsEqual(krow_user, *exp)) {
+				st.llvm_vs_kernel_mismatches++;
+				char buf[384];
+				snprintf(buf, sizeof(buf),
+					 "PC=0x%" PRIx64 " err_u=%d kernel(%s) llvm(%s)",
+					 pc, err_u, formatRow(krow_user).c_str(),
+					 formatRow(*exp).c_str());
+				recordIssue(st, opts, "llvm_vs_kernel_dwarf",
+					    buf);
+			}
+
+			if (can_test_kmem && fde_rel) {
+				dwarf_cfi_row krow_kmem{};
+				uintptr_t base_u =
+					reinterpret_cast<uintptr_t>(kmem_arena.data());
+				unsigned long kpc = (unsigned long)(
+					base_u +
+					static_cast<uintptr_t>(pc - min_eh_vma));
+				int err_k = dwarf_cfi_unwind_eh_frame_hdr(
+					kmem_hdr, eh_hdr_bytes.size(),
+					kmem_eh_start, kmem_eh_end, kpc,
+					&AS.karch, &krow_kmem);
+				st.kmem_pc_checks++;
+				if (err_k != err_u ||
+				    (err_u == 0 &&
+				     !rowsEqual(krow_kmem, krow_user))) {
+					st.kmem_vs_user_mismatches++;
+					char buf[384];
+					snprintf(buf, sizeof(buf),
+						 "PC=0x%" PRIx64 " err_k=%d err_u=%d kmem(%s) user(%s)",
+						 pc, err_k, err_u,
+						 formatRow(krow_kmem).c_str(),
+						 formatRow(krow_user).c_str());
+					recordIssue(st, opts,
+						    "kmem_vs_user_dwarf", buf);
+				}
+			}
+		}
+	}
+
+	std::sort(fde_ranges.begin(), fde_ranges.end(),
+		  [](const FDERange &a, const FDERange &b) {
+			  return a.start < b.start;
+		  });
+	return 0;
+}
+
+static int verifyFile(const char *path, const VerifyOptions &opts)
+{
+	auto BufOrErr = MemoryBuffer::getFile(path);
+	if (!BufOrErr) {
+		errs() << "Failed to open " << path << "\n";
+		return 1;
+	}
+	auto ObjOrErr =
+		ObjectFile::createObjectFile(BufOrErr.get()->getMemBufferRef());
+	if (!ObjOrErr) {
+		consumeError(ObjOrErr.takeError());
+		errs() << "Not an object file: " << path << "\n";
+		return 1;
+	}
+	ObjectFile &Obj = *ObjOrErr.get();
+	if (!isa<ELFObjectFileBase>(&Obj)) {
+		errs() << "Not an ELF object file: " << path << "\n";
+		return 1;
+	}
+	if (Obj.isRelocatableObject()) {
+		errs() << path
+		       << ": relocatable ET_REL objects are not supported\n";
+		return 1;
+	}
+
+	if (Obj.is64Bit() && sizeof(unsigned long) < 8) {
+		errs() << path
+		       << ": 64-bit ELF verification requires a 64-bit host build\n";
+		return 1;
+	}
+
+	ArchSpec AS;
+	if (!getArchSpec(Obj, AS)) {
+		errs() << "Unsupported architecture in " << path << "\n";
+		return 1;
+	}
+
+	StringRef eh_bytes, eh_hdr_bytes;
+	uint64_t eh_vma = 0, eh_hdr_vma = 0;
+
+	for (const SectionRef &Sec : Obj.sections()) {
+		Expected<StringRef> NameOrErr = Sec.getName();
+		if (!NameOrErr) {
+			consumeError(NameOrErr.takeError());
+			continue;
+		}
+		StringRef Name = *NameOrErr;
+		Expected<StringRef> DataOrErr = Sec.getContents();
+		if (!DataOrErr) {
+			consumeError(DataOrErr.takeError());
+			continue;
+		}
+		StringRef Data = *DataOrErr;
+		uint64_t Addr = Sec.getAddress();
+
+		if (Name == ".eh_frame") {
+			eh_bytes = Data;
+			eh_vma = Addr;
+		} else if (Name == ".eh_frame_hdr") {
+			eh_hdr_bytes = Data;
+			eh_hdr_vma = Addr;
+		}
+	}
+
+	if (eh_bytes.empty() || eh_hdr_bytes.empty() ||
+	    eh_hdr_bytes.size() < 12) {
+		errs() << path << ": missing .eh_frame or .eh_frame_hdr\n";
+		return 1;
+	}
+
+	host_vma_seg segs[2] = {
+		{(unsigned long)eh_hdr_vma, eh_hdr_bytes.size(),
+		 reinterpret_cast<const uint8_t *>(eh_hdr_bytes.data())},
+		{(unsigned long)eh_vma, eh_bytes.size(),
+		 reinterpret_cast<const uint8_t *>(eh_bytes.data())},
+	};
+	host_set_vma_segs(segs, 2);
+
+	bool eh_bounds_ok = eh_hdr_vma <= UINT64_MAX - eh_hdr_bytes.size() &&
+			    eh_vma <= UINT64_MAX - eh_bytes.size();
+	uint64_t min_eh_vma = std::min(eh_hdr_vma, eh_vma);
+	uint64_t max_eh_end = eh_bounds_ok
+				  ? std::max(eh_hdr_vma + eh_hdr_bytes.size(),
+					     eh_vma + eh_bytes.size())
+				  : 0;
+	std::vector<uint8_t> kmem_arena;
+	bool can_test_kmem =
+		eh_bounds_ok && (max_eh_end >= min_eh_vma) &&
+		(max_eh_end - min_eh_vma) <= (64ULL * 1024 * 1024) &&
+		isRelativeEhEncoding((uint8_t)eh_hdr_bytes[1]) &&
+		isRelativeEhEncoding((uint8_t)eh_hdr_bytes[3]);
+	const uint8_t *kmem_hdr = nullptr;
+	const uint8_t *kmem_eh_start = nullptr;
+	const uint8_t *kmem_eh_end = nullptr;
+	if (can_test_kmem) {
+		kmem_arena.assign(max_eh_end - min_eh_vma, 0);
+		memcpy(kmem_arena.data() + (eh_hdr_vma - min_eh_vma),
+		       eh_hdr_bytes.data(), eh_hdr_bytes.size());
+		memcpy(kmem_arena.data() + (eh_vma - min_eh_vma),
+		       eh_bytes.data(), eh_bytes.size());
+		kmem_hdr = kmem_arena.data() + (eh_hdr_vma - min_eh_vma);
+		kmem_eh_start = kmem_arena.data() + (eh_vma - min_eh_vma);
+		kmem_eh_end = kmem_eh_start + eh_bytes.size();
+		uintptr_t h_addr = reinterpret_cast<uintptr_t>(kmem_hdr);
+		if (h_addr < 0x80000000ULL ||
+		    h_addr > UINTPTR_MAX - 0x80000000ULL)
+			can_test_kmem = false;
+	}
+
+	VerifyStats st;
+	std::vector<FDERange> fde_ranges;
+	if (verifyOracle1Dwarf(Obj, AS, eh_hdr_vma, eh_hdr_bytes, min_eh_vma,
+			       can_test_kmem, kmem_arena, kmem_hdr,
+			       kmem_eh_start, kmem_eh_end, opts, st,
+			       fde_ranges) != 0) {
+		errs() << path << ": LLVM getEHFrame() failed\n";
+		return 1;
+	}
+
+	bool oracle1_fail = (st.llvm_vs_kernel_mismatches > 0 ||
+			     st.kmem_vs_user_mismatches > 0);
+
+	if (opts.quiet && !oracle1_fail) {
+		printf("%s: OK (FDEs: %" PRIu64 "/%" PRIu64 ")\n",
+		       path, st.fdes_minimal_supported, st.fdes_total);
+		fflush(stdout);
+		return 0;
+	}
+
+	printf("=== %s (%s) ===\n", path, AS.triple_str);
+	printf("  [Oracle 1: LLVM Reference DWARF vs Kernel Minimal DWARF]\n");
+	printf("    FDEs total / Minimal-supported : %" PRIu64 " / %" PRIu64
+	       " (%.2f%%)\n",
+	       st.fdes_total, st.fdes_minimal_supported,
+	       st.fdes_total ? 100.0 * st.fdes_minimal_supported / st.fdes_total
+			     : 0.0);
+	printf("    Transition PCs evaluated       : %" PRIu64 "\n",
+	       st.fde_pc_checks);
+	printf("    LLVM vs Kernel mismatches      : %" PRIu64 "\n",
+	       st.llvm_vs_kernel_mismatches);
+	if (st.kmem_pc_checks > 0)
+		printf("    kmem vs user stream mismatches : %" PRIu64
+		       " (%" PRIu64 " PCs)\n",
+		       st.kmem_vs_user_mismatches, st.kmem_pc_checks);
+	for (const auto &kv : st.mismatch_reasons)
+		printf("      - %-28s : %" PRIu64 "\n", kv.first.c_str(),
+		       kv.second);
+	for (const auto &s : st.sample_issues)
+		printf("      sample: %s\n", s.c_str());
+
+	printf("\n");
+	fflush(stdout);
+	return oracle1_fail ? 1 : 0;
+}
+
+static void printUsage(const char *prog)
+{
+	printf("Usage: %s [options] <elf_file> [elf_file...]\n"
+	       "\n"
+	       "Options:\n"
+	       "  --strict           Fail (exit 1) on any instruction or ORC diff\n"
+	       "                     (Oracle 1 DWARF interpreter mismatches always fail)\n"
+	       "  --max-samples <N>  Maximum sample diagnostics per category (default: 6)\n"
+	       "  -q, --quiet        Print single-line summary when verification succeeds\n"
+	       "  -h, --help         Show this help message\n",
+	       prog);
+}
+
+int main(int argc, char **argv)
+{
+	InitLLVM X(argc, argv);
+	InitializeAllTargetInfos();
+	InitializeAllTargetMCs();
+	InitializeAllDisassemblers();
+
+	VerifyOptions opts;
+	std::vector<const char *> files;
+
+	for (int i = 1; i < argc; i++) {
+		StringRef arg(argv[i]);
+		if (arg == "-h" || arg == "--help") {
+			printUsage(argv[0]);
+			return 0;
+		} else if (arg == "--strict") {
+			opts.strict = true;
+		} else if (arg == "-q" || arg == "--quiet") {
+			opts.quiet = true;
+		} else if (arg == "--max-samples") {
+			if (i + 1 >= argc) {
+				errs() << "--max-samples requires an integer argument\n";
+				return 1;
+			}
+			const char *val_str = argv[++i];
+			char *endp = nullptr;
+			errno = 0;
+			unsigned long v = strtoul(val_str, &endp, 10);
+			if (val_str[0] < '0' || val_str[0] > '9' ||
+			    !endp || *endp != '\0' || errno == ERANGE ||
+			    v > SIZE_MAX / 8) {
+				errs() << "Invalid --max-samples value: "
+				       << val_str << "\n";
+				return 1;
+			}
+			opts.max_samples = (size_t)v;
+		} else if (arg.starts_with("-")) {
+			errs() << "Unknown option: " << arg << "\n";
+			printUsage(argv[0]);
+			return 1;
+		} else {
+			files.push_back(argv[i]);
+		}
+	}
+
+	if (files.empty()) {
+		printUsage(argv[0]);
+		return 1;
+	}
+
+	int rc = 0;
+	for (const char *f : files)
+		rc |= verifyFile(f, opts);
+	return rc;
+}
diff --git a/tools/unwind/verify_unwind.hpp b/tools/unwind/verify_unwind.hpp
new file mode 100644
index 000000000000..04bf8e914f17
--- /dev/null
+++ b/tools/unwind/verify_unwind.hpp
@@ -0,0 +1,105 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_UNWIND_VERIFY_UNWIND_H
+#define _TOOLS_UNWIND_VERIFY_UNWIND_H
+
+#pragma GCC diagnostic push
+#pragma GCC diagnostic ignored "-Wunused-parameter"
+#include "llvm/ADT/ArrayRef.h"
+#include "llvm/ADT/StringRef.h"
+#include "llvm/MC/MCDisassembler/MCDisassembler.h"
+#include "llvm/MC/MCInstPrinter.h"
+#include "llvm/MC/MCInstrAnalysis.h"
+#include "llvm/MC/MCInstrInfo.h"
+#include "llvm/MC/MCRegisterInfo.h"
+#include "llvm/MC/MCSubtargetInfo.h"
+#include "llvm/TargetParser/Triple.h"
+#pragma GCC diagnostic pop
+
+#include <cstddef>
+#include <cstdint>
+#include <map>
+#include <string>
+#include <vector>
+
+#include "dwarf_cfi_host.h"
+
+/**
+ * struct VerifyOptions - Command-line configuration for verify_unwind
+ * @strict: Return exit status 1 if Oracle 2 or Oracle 3 finds any instruction
+ *          or ORC discrepancy (Oracle 1 mismatches always return exit status 1).
+ * @quiet: Emit a single-line summary per verified file when no failure occurs.
+ * @max_samples: Maximum number of diagnostic mismatch samples printed per kind.
+ */
+struct VerifyOptions {
+	bool strict = false;
+	bool quiet = false;
+	size_t max_samples = 6;
+};
+
+/**
+ * struct ArchSpec - Target architecture parameters for LLVM MC and kernel CFI
+ * @llvm_arch: LLVM Triple::ArchType identifier.
+ * @triple_str: Target triple passed to LLVM TargetRegistry / MCDisassembler.
+ * @features: Subtarget feature string enabling ISA extensions in disassembly
+ *            (e.g. PAC/BTI on AArch64, compressed RVC on RISC-V).
+ * @karch: Kernel DWARF register mapping passed to kernel/unwind/dwarf_cfi.c.
+ * @entry_cfa_off: Byte offset from entry SP to caller's SP (8 on x86_64 where
+ *                 CALL pushes the 8-byte return address; 0 on arm64/riscv64).
+ * @ra_on_entry_stack: True if the return address starts at *(entry_SP + 0)
+ *                     rather than in @karch.ra_reg.
+ */
+struct ArchSpec {
+	llvm::Triple::ArchType llvm_arch;
+	const char *triple_str;
+	const char *features;
+	dwarf_cfi_arch karch;
+	int32_t entry_cfa_off;
+	bool ra_on_entry_stack;
+};
+
+/**
+ * struct VerifyStats - Aggregated verification counters and diagnostic samples
+ */
+struct VerifyStats {
+	// Oracle 1: LLVM Reference DWARF vs Kernel Minimal DWARF
+	bool has_eh = false;
+	uint64_t fdes_total = 0;
+	uint64_t fdes_minimal_supported = 0;
+	uint64_t fdes_outside_minimal = 0;
+	uint64_t fde_pc_checks = 0;
+	uint64_t kmem_pc_checks = 0;
+	uint64_t kmem_vs_user_mismatches = 0;
+	uint64_t llvm_vs_kernel_mismatches = 0;
+
+	std::map<std::string, uint64_t> mismatch_reasons;
+	std::vector<std::string> sample_issues;
+};
+
+struct FDERange {
+	uint64_t start;
+	uint64_t end;
+	bool supported;
+	bool signal;
+};
+
+struct ExecSec {
+	std::string name;
+	uint64_t vma;
+	llvm::StringRef bytes;
+};
+
+struct FuncSym {
+	uint64_t addr;
+	uint64_t size;
+	std::string name;
+};
+
+bool rowsEqual(const dwarf_cfi_row &a, const dwarf_cfi_row &b);
+
+void recordIssue(VerifyStats &st, const VerifyOptions &opts,
+		 const std::string &reason, const std::string &detail);
+
+llvm::ArrayRef<uint8_t> findExecBytes(const std::vector<ExecSec> &exec_secs,
+				      uint64_t addr, uint64_t len);
+
+#endif /* _TOOLS_UNWIND_VERIFY_UNWIND_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

