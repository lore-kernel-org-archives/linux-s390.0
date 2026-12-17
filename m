Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486762;
	b=C576SnD0CcHmCQf7ryn6i1KIpfOmqJqZXpAqnppJ4ZY5O7y5RR6EAZvWWxFGBYuLOJ7t
	 iSDDmqXOHUEXxKFNoPsRBQf0ZubqEP+IbtLoZrmkz4tGqoKueCc4fW7e6eKWp2pPu7hDq
	 t8MviXuOB9rOSHVJpLtBJPn3tM3D/1jBWIme2BYV14T+Z7st+QwtI/jbkDbJHm4JTZ05Q
	 Fhrkixtagl7+4P16xaVihWBkur8x7V4cKvakibX3ykx9vrDsMlX0A9giJxpk0/QSMLnnR
	 8Zii8o0GLeUU0/4sUHG0gKm934eE63jrdgx6NVH9TKtZk4sJYH4NvaPnw7owquRtZTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pRKDGpQXNltQ/xJTOqGnR06maNPw/8CUD3iqAxWkizA=;
	b=lUNLdfa5E08X5VlLzWLG8qP4QTONHq1+Q/z6KqfQbhvhA7alGQ6tx55m+zTqKt46cNj8
	 PZHTzUq/IoGV+xhdIVndvck5H4o5McWI8G+JvO/kZBF2zaaYGV+cVDBTh2ztIlRyWtsMu
	 sZ5U28XMQUVsKjCTJ4gpfu19/UnOaZ6aBn6K4ETVK47qJFXiqdH9Tx34U3r+FWX6G+9BH
	 F6eyzxB4oUcEX/+IxtiWVZ6uB6whLfLxUrZX8iNkyX81TivTBqw0ih49p7org4/WGAsgD
	 74vaZFA6ZSr2cjEGPGhrf76IMZB1+bfHahO6zkl9T/U+IKJuLqQmq9aiSIw083km7Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BPeVJI36;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFF9606A327
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABFF9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BPeVJI36
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so409447eec.1
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486761; x=1798091561; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pRKDGpQXNltQ/xJTOqGnR06maNPw/8CUD3iqAxWkizA=;
        b=BPeVJI369/hVP+QBFuw/VaPx+vXnE8sITMg+kuvpm469hQ8g6i+CY0BeqygOBNVEal
         93NtR514gccFyKLIir7KFdpGNL4kUieH5l7xivwdDLDX15PhtfuN8y0ALzGnL/g1g6A7
         LYpSHUvw8zxWL81kAltujLXGOjEQkJKrO4NMVlxAwtTcKPj07EEncj9oiFqna4QlIeub
         xargsOQlm7hRJ20EJBBbIsxHEmIFzMTiiAzsMIYiYB2fZIG/bnEA8+/GWS8WC92jVC84
         UuvbWI2bjVVgqiKwXEwVtfckzW473MZY98YoI0V3Mv45gk6mfq0tMU94H0Wlm9mse4ox
         7d1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486761; x=1798091561;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRKDGpQXNltQ/xJTOqGnR06maNPw/8CUD3iqAxWkizA=;
        b=Jp4RjyPFkiQIoKF0kpBYsJR0NIr1h1vxJoSrHVuDCH0d6JoSMpAYNSxCoIvfWkV/1/
         tI9W11JLI6cDjqFiSKusW69a17g+/DN+lAW3B9DvwxGSFh3M7Oa8d0Izb4+3DUVD85sw
         yAueWwFNsIk2b1a8FxB9erioSaSranq6UlnOUKkq9bztn0ri8dZ9f/6EOBUy8J031IkF
         mbUA0A/euuNvZaJdzblqFTB4nVh7vVPRtNS1Vtjpp1tTKlcE5TCMLcNcYuW2wwivLYNj
         t1NnKQ/CYaTzEwK1FrxMqfr9MprA19Xpcg7tfRgLvl/6jYuK1x4Ww65gLP0MKpx6hsLS
         0SWQ==
X-Forwarded-Encrypted: i=1; AL+hErEl9fIn9ulm0uYt907rfYTOTcD7DRc9gF/42C0UC4em3alRYjGLAFrb9bgf8uvHu/ku4XtC5jIScckL@vger.kernel.org
X-Gm-Message-State: AB4q+uFPGU559tLBUX2Spca6+8UQowdBpiVQ6Zyb7XJPQrJXI5dXqC4m
	ivgAKsYoClDQv2MP6cAIMDIMkmkIrbvIQw6fdmgoDjiPa+mP9FhTYsrVt2+tiaSokIqqCJHQhvm
	fC5gFbliKJw==
X-Received: from dyev9.prod.google.com ([2002:a05:7300:4309:b0:387:3061:2f14])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2306:b0:38a:654:a30d
 with SMTP id 5a478bee46e88-38a725a51bamr783001eec.6.1797486760006; Wed, 16
 Dec 2026 21:52:40 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:16 -0800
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
Message-ID: <20261217055226.1748829-2-irogers@google.com>
Subject: [RFC PATCH v3 01/11] tools headers: Add linux/kmsan-checks.h copy
 from the kernel sources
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
2.98.0.rc1.299.g237ac43ce3-goog

