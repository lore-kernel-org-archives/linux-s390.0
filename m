Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291600;
	b=MNC+7UZu6VX5ZcXkScrtdyOfIVD4USXF0f7gv/CYyrNSQiqPy5GqNCsSAV1zM07pN6t6
	 XAJ/Quii9f2IfgrPtI1VXaekwKOh8MYtJP9z+tX5xL48kALOIHGw7Ms21vRe71DZFS/NC
	 WKIcvC/Eg80hFpKR1KHoOYvVj8QmhqEYiXZDdGmhgbVqSzXfBBfPZdLWyh/I4xGJ4V81J
	 ysz4DzEC4PIpyT1zWJAOPnjOc3+kSOiPbA5PagGYkuCU6Ra1YB/H7ozCc7BwTrkEErA/b
	 EzNkvBLcFe0vq4ltJZQ2pQSvGF5r8ktvj5DZXDwugakSDr9IiiwG33CLZFHZRxXfUoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QjLakJH7jMujgmik/xBkXp3/eEwRKy3LgenvKi4tOzs=;
	b=BHQwJ0IKZ1ybnkVVl8vXl4icd5Uiz6xYJGiSswppUiTTngzx+hbNO2A3wXVD+RqOApX8
	 mrpraGnwZt0OucjCAnzLwaKOlUADhEYXDGzM1q1ZwX5aaE+Q6eKGZ3w/NufOeJwKN0Z3k
	 ORcPFC+uEZXHtqgJqvUVJeGXIEKc4mux6EftRBLN64ZBK/qb4nAgXTbSDFOS+okS+Fsdj
	 Bz10BjpaKO8qX8+XucPi6ONosCDBTvb7SVY9HAQAe0riW9/eiitQ1rruczwBDMdxllRsr
	 tJCowV5Gskd8kMedWrc/GE1xyu4my4tQDvt3MLVP6w/Uud8lgxw2JYgLn0ixJgCb1HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Jh6yI/at";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CC1606A69C
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 23:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CC1606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jh6yI/at
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso116991eec.0
        for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291599; x=1797896399; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QjLakJH7jMujgmik/xBkXp3/eEwRKy3LgenvKi4tOzs=;
        b=Jh6yI/atUb++tHdtfEygAuHvz+kTXonBS0PbManXx4IgY+o9sHc0gx+jtgkfHLrBZR
         6ckOJOrTnnDpwvk3tQfJ2/XNI3tuHgQyT3lqLNj3k249/bj9XUFIHgQLzMuwSqCkUayz
         h4oJybvBFSypcs/x1WvN5Bkmc3UBdzQcCOU+eaN9yEOoXPbrjjMnJI+/FumY7t9ntpWN
         g8reypRk4EjvK4iZjmAWbAiWvW46aYrSmb62+CBBHAIg12YIq533FVa6KuHBlPcImwbC
         g5y0/ZuO6M1FwyDQvotR4c5281IJN2S9xzqHyyPGj9T6qqJ36HR0ffs9uowVMmXoJDiU
         KWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291599; x=1797896399;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QjLakJH7jMujgmik/xBkXp3/eEwRKy3LgenvKi4tOzs=;
        b=23XkBhzA8vHf0rac9QOjbLfHSk0dujBnLvCXiXIYsSE52VNafENwCeIPt2ofkEk34Y
         CWeq7tpElWPsQnjygPCQ0rqZBCUTvY0J8kZDPU93+VctH7NEdHLHMxii5qleiRXWWaBN
         Har+SrmF21Q806pBfIpZvFKl/LJ4SkCbH8Tx02M5/kGBx8Ba0x95i32UWCxuBPz/8cZp
         i4Z2dTK2d9qfmx3cWZPx+uzDxESpu/8r0HHBr2TNBmkgTHqlfTFJQtroBxSZ6JFlBHLp
         jEI4ZH6/tUGUoRjzoZmUuyKQ0RWWzHJYxv+XcRRaygzNQ2xEWbwZllXOc2/wHP+2EvcG
         aaDw==
X-Forwarded-Encrypted: i=1; AL+hErEwpwP6VvWG9CA8COSNxWfQhqCunXHOW2SLA9TNUlExmHsvi7bO5sNt2P+01TEShDyhzLY1bG1ioA6K@vger.kernel.org
X-Gm-Message-State: APuU4Z+8eL2snRyyVvWWQ/C1ervnX4N7Vy1Zj5qVktXh7HTCff/oKc5b
	qUxPYXwTh3rNRLKW7vjBCKKzBreZlFTECKuPnDxZh9tMuRlG5gJwW6ceaxkRuKT04SdkD/0O5o/
	xPKla+XAJSg==
X-Received: from dloo7-n2.prod.google.com ([2002:a05:7023:a47:20b0:1b6:2cad:1916])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cbd1:20b0:19a:20d3:a3d6
 with SMTP id a92af1059eb24-1b6250e5d46mr5296742c88.1.1797291598915; Mon, 14
 Dec 2026 15:39:58 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:28 -0800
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
Message-ID: <20261214233929.2816999-11-irogers@google.com>
Subject: [RFC PATCH v2 10/11] tools/unwind: Decode DWARF CFI in target
 endianness in verify_unwind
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

From: Jens Remus <jremus@linux.ibm.com>

kernel/unwind/dwarf_cfi.c defines native-endian cfi_get_u16/u32/u64
using __builtin_memcpy (guarded with #ifndef).  When tools/unwind
compiles dwarf_cfi.c verbatim into verify_unwind, running on a host
whose byte order differs from the target ELF under inspection (such as
an s390 host verifying an x86_64, aarch64, or riscv64 ELF, or an x86_64
host verifying an s390x ELF) causes dwarf_cfi.c to decode multi-byte
fields in host byte order instead of target byte order.

In tools/unwind, introduce host_set_target_endianness() and provide
overriding cfi_get_u16/u32/u64 helpers that load the value with memcpy()
and convert it from little- or big-endian, selected at run time.  Set
the byte order per file from the ELF in verify_unwind.cpp.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
[irogers: moved the kernel/unwind/dwarf_cfi.c #ifndef guards into the
 core interpreter series]
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/unwind/dwarf_cfi_host.c  | 38 ++++++++++++++++++++++++++++++++++
 tools/unwind/dwarf_cfi_host.h  |  8 +++++++
 tools/unwind/verify_unwind.cpp |  1 +
 3 files changed, 47 insertions(+)

diff --git a/tools/unwind/dwarf_cfi_host.c b/tools/unwind/dwarf_cfi_host.c
index abcda641a14d..25e87e8e6310 100644
--- a/tools/unwind/dwarf_cfi_host.c
+++ b/tools/unwind/dwarf_cfi_host.c
@@ -6,6 +6,7 @@
  * direct kmem noinstr path.
  */
 
+#include <endian.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdint.h>
@@ -16,6 +17,43 @@
 
 static const struct host_vma_seg *g_segs;
 static size_t g_nsegs;
+static bool g_target_le = true;
+
+void host_set_target_endianness(bool le)
+{
+	g_target_le = le;
+}
+
+/*
+ * The inspected ELF's byte order may differ from the host's, so override the
+ * native accessors of kernel/unwind/dwarf_cfi.c.
+ */
+static inline u16 cfi_get_u16(const u8 *p)
+{
+	u16 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le16toh(val) : be16toh(val);
+}
+#define cfi_get_u16 cfi_get_u16
+
+static inline u32 cfi_get_u32(const u8 *p)
+{
+	u32 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le32toh(val) : be32toh(val);
+}
+#define cfi_get_u32 cfi_get_u32
+
+static inline u64 cfi_get_u64(const u8 *p)
+{
+	u64 val;
+
+	memcpy(&val, p, sizeof(val));
+	return g_target_le ? le64toh(val) : be64toh(val);
+}
+#define cfi_get_u64 cfi_get_u64
 
 void host_set_vma_segs(const struct host_vma_seg *segs, size_t nsegs)
 {
diff --git a/tools/unwind/dwarf_cfi_host.h b/tools/unwind/dwarf_cfi_host.h
index 55676bc880b1..718be7093ab7 100644
--- a/tools/unwind/dwarf_cfi_host.h
+++ b/tools/unwind/dwarf_cfi_host.h
@@ -34,6 +34,14 @@ struct host_vma_seg {
 
 void host_set_vma_segs(const struct host_vma_seg *segs, size_t nsegs);
 
+/**
+ * host_set_target_endianness() - Select the byte order used to decode CFI data
+ * @le: True when the inspected ELF is little-endian, false for big-endian.
+ *
+ * The ELF under inspection may differ in byte order from the host.
+ */
+void host_set_target_endianness(bool le);
+
 #ifdef __cplusplus
 }
 #endif
diff --git a/tools/unwind/verify_unwind.cpp b/tools/unwind/verify_unwind.cpp
index 5bdfe0e04b14..0cc8d364e5b7 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -600,6 +600,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		errs() << "Unsupported architecture in " << path << "\n";
 		return 1;
 	}
+	host_set_target_endianness(Obj.isLittleEndian());
 
 	StringRef eh_bytes, eh_hdr_bytes, orc_bytes, orc_ip_bytes;
 	uint64_t eh_vma = 0, eh_hdr_vma = 0, orc_ip_vma = 0;
-- 
2.56.1.987.g2ec0ab4260-goog

