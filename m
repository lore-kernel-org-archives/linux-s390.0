Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291579;
	b=XgxX+YGHurgIQBst24Af85xWSTQZdcCaFk7pJ7BBV9NSv1FzXvP+omfSdYjOMZi1BjWJ
	 l9n6Mkrq5CWrq7jMqw/iNiID4Fxd0OCwePXAlyja8oD2sAf2t1KtharHmcOp+8gm5ttWr
	 jTFG0vkR/iyc9p9x4HWFuKrLKkVdVcwYt5KQ1+SVzo3F5XX0qh58SxRQ50hk9/Ip/XjUa
	 C4dPW1uETUSN1Ik8h6XPeAnuDwCom4a4JA3IBf3LaXVXjRYj1xi+RKSJFLOsFuW3lNwti
	 DRXF4d/M+AX9rz0ikFmtIhLt0DADAMGVeXYk8mKCmwzdaIYqwLLm7MvLfEof/9Qorkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
	b=kCVDhaRFoHjCYCl9Wg4JAcr1Ob0xA6R6PQy620vvOB9VRNoO4LwlEPOORWNv6Q7h8b7l
	 1IHzdNE0UfpKrDfj1soaCLzVfsQIkRZH4dx6msXdtxr+Y8VAaoYEile66S6PW4FAVk8ya
	 juM1CKMqc87agFtb7lT3TC+foxee3+d8vSN6FtHKqpyUtzZyCGhYzptOZEUUuwPRqL1Mf
	 eoivwrdYLgI2anAHTMJl+fzKGDteOcnpKOfLCvSL5mtqCUbNLe7qNPGnN+WWaFiNXFl96
	 RGoIxUm5CwIpI+P5Tv5vSV4APoRdv/OHkq/voFYzZ9+fTPZBV1f3soLInEQVzFB9CZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H2HYVMsZ;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39480606A332
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 23:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39480606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H2HYVMsZ
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8643c5315b3so83341a34.1
        for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291578; x=1797896378; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
        b=H2HYVMsZayM+OIcm0X93KDB24lVDi8lK99t2e4+U3czZBHBSYcPJuow/88SJvrMtXj
         z1BCKQzU3CrIvSjbkbzYFH6WKXGfokMsJm3mPDlnOx4hnzWoPAHotU1DL1nnajA74a6i
         ujmgjba7TVcEpnqJhQOa/AX39ZvfQl94dT1ilAxvowF5oLTvEhF/bdVt5te0XhP3G2hW
         ODiRqG4/5GGJ050v10K/RP4fl6Y0d5fXfiJLIfr02JJq6zAy942bjh+wSeBPLPd8qVCY
         xfOg3BtdA7SlUqtWsktBlH8YB0RoPNUuoCxW4B5mlC3o00yhXqNTYAs+vtbe3dEC3yCg
         WBYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291578; x=1797896378;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZW4gXO4cVzMvEBc0bkYPu6JMivPORFuy8JyZwIq5E8=;
        b=LNcSRItkRVCMG4W/hobvEyhVc/4jqpJLhYd7Wd/y8yILT6ENhm4iGVslCH3XhYJhBy
         oce2ut01vyorucQEYXrZ6wwu8q1KKzRhARonGBeOaTkoMuYETnHnUSRRd/SvcVR+5xQU
         Jwhaw7CHEKEgDC8I/g9Rf8qyNlyc/8Q86Wdj1R7mc379CaoAnak6uAqk5zAkyS/3ubfG
         WO0jyqufhvMoyJtK55oteGbbSg4VEmS7wGAALr5ZLZfDENAieExoXrnEzUH+OhoQ995l
         3WieCwr/oha6YQGq6Oo8mxYgUvC/SEtc1DRU0UhFyZynyU97jbYnVoKN/FJmcGwy3Xu9
         Bwig==
X-Forwarded-Encrypted: i=1; AL+hErHR4RdKUIOlQ36gtrzEa18wvD1B0F+AdCnRYs8ECB0yz44Pk+Zd2Eo8y5RP/Z3Tqog0MtMD6IfhF/a+@vger.kernel.org
X-Gm-Message-State: APuU4Z8HhHYhS16mjmoYNsbh3OUGnRsVR8f1XXqaxPa0eo0Js49lDclW
	/seFf2dvSOQxI/Eojmj4hBjVvMBKnKMuSNmG16PN+Acc/RSe3qudQkTRYoS9FQTg+vA7HBCHHqr
	Vsl23rDV/xA==
X-Received: from otbu10.prod.google.com ([2002:a05:6830:6dca:b0:864:8d6c:3c6c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:2309:b0:862:acfe:9281
 with SMTP id 46e09a7af769-8657990d0d8mr459427a34.15.1797291577838; Mon, 14
 Dec 2026 15:39:37 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:19 -0800
In-Reply-To: <20261214233929.2816999-1-irogers@google.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233929.2816999-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233929.2816999-2-irogers@google.com>
Subject: [RFC PATCH v2 01/11] tools headers: Add linux/kmsan-checks.h copy
 from the kernel sources
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, dylanbhatch@google.com
Cc: linux-perf-users@vger.kernel.org, peterz@infradead.org, 
	jpoimboe@kernel.org, rostedt@goodmis.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	nathan@kernel.org, ndesaulniers@google.com, morbo@google.com, 
	justinstitt@google.com, llvm@lists.linux.dev, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, wnliu@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Copy include/linux/kmsan-checks.h to tools/include/linux/kmsan-checks.h
so host tools in tools/ can compile kernel sources using
kmsan_unpoison_memory() without referencing ../../include/linux
directly, and register it in tools/perf/check-headers.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/kmsan-checks.h | 98 ++++++++++++++++++++++++++++++
 tools/perf/check-headers.sh        |  1 +
 2 files changed, 99 insertions(+)
 create mode 100644 tools/include/linux/kmsan-checks.h

diff --git a/tools/include/linux/kmsan-checks.h b/tools/include/linux/kmsan-checks.h
new file mode 100644
index 000000000000..e1082dc40abc
--- /dev/null
+++ b/tools/include/linux/kmsan-checks.h
@@ -0,0 +1,98 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * KMSAN checks to be used for one-off annotations in subsystems.
+ *
+ * Copyright (C) 2017-2022 Google LLC
+ * Author: Alexander Potapenko <glider@google.com>
+ *
+ */
+
+#ifndef _LINUX_KMSAN_CHECKS_H
+#define _LINUX_KMSAN_CHECKS_H
+
+#include <linux/types.h>
+
+#ifdef CONFIG_KMSAN
+
+/**
+ * kmsan_poison_memory() - Mark the memory range as uninitialized.
+ * @address: address to start with.
+ * @size:    size of buffer to poison.
+ * @flags:   GFP flags for allocations done by this function.
+ *
+ * Until other data is written to this range, KMSAN will treat it as
+ * uninitialized. Error reports for this memory will reference the call site of
+ * kmsan_poison_memory() as origin.
+ */
+void kmsan_poison_memory(const void *address, size_t size, gfp_t flags);
+
+/**
+ * kmsan_unpoison_memory() -  Mark the memory range as initialized.
+ * @address: address to start with.
+ * @size:    size of buffer to unpoison.
+ *
+ * Until other data is written to this range, KMSAN will treat it as
+ * initialized.
+ */
+void kmsan_unpoison_memory(const void *address, size_t size);
+
+/**
+ * kmsan_check_memory() - Check the memory range for being initialized.
+ * @address: address to start with.
+ * @size:    size of buffer to check.
+ *
+ * If any piece of the given range is marked as uninitialized, KMSAN will report
+ * an error.
+ */
+void kmsan_check_memory(const void *address, size_t size);
+
+/**
+ * kmsan_copy_to_user() - Notify KMSAN about a data transfer to userspace.
+ * @to:      destination address in the userspace.
+ * @from:    source address in the kernel.
+ * @to_copy: number of bytes to copy.
+ * @left:    number of bytes not copied.
+ *
+ * If this is a real userspace data transfer, KMSAN checks the bytes that were
+ * actually copied to ensure there was no information leak. If @to belongs to
+ * the kernel space (which is possible for compat syscalls), KMSAN just copies
+ * the metadata.
+ */
+void kmsan_copy_to_user(void __user *to, const void *from, size_t to_copy,
+			size_t left);
+
+/**
+ * kmsan_memmove() - Notify KMSAN about a data copy within kernel.
+ * @to:   destination address in the kernel.
+ * @from: source address in the kernel.
+ * @size: number of bytes to copy.
+ *
+ * Invoked after non-instrumented version (e.g. implemented using assembly
+ * code) of memmove()/memcpy() is called, in order to copy KMSAN's metadata.
+ */
+void kmsan_memmove(void *to, const void *from, size_t to_copy);
+
+#else
+
+static inline void kmsan_poison_memory(const void *address, size_t size,
+				       gfp_t flags)
+{
+}
+static inline void kmsan_unpoison_memory(const void *address, size_t size)
+{
+}
+static inline void kmsan_check_memory(const void *address, size_t size)
+{
+}
+static inline void kmsan_copy_to_user(void __user *to, const void *from,
+				      size_t to_copy, size_t left)
+{
+}
+
+static inline void kmsan_memmove(void *to, const void *from, size_t to_copy)
+{
+}
+
+#endif
+
+#endif /* _LINUX_KMSAN_CHECKS_H */
diff --git a/tools/perf/check-headers.sh b/tools/perf/check-headers.sh
index 531c0e0e84df..76fc6e20096c 100755
--- a/tools/perf/check-headers.sh
+++ b/tools/perf/check-headers.sh
@@ -28,6 +28,7 @@ declare -a FILES=(
   "include/vdso/unaligned.h"
   "include/linux/gfp_types.h"
   "include/linux/hash.h"
+  "include/linux/kmsan-checks.h"
   "include/linux/list-sort.h"
   "include/uapi/linux/hw_breakpoint.h"
   "arch/x86/include/asm/cpufeatures.h"
-- 
2.56.1.987.g2ec0ab4260-goog

