Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486805;
	b=osomBFBMI59UQ97fWBEyP4buI27cssQTWZGhFvFhq6sdBYZpApb8+24gQteCVY5z92FK
	 XaEZcu35NW5Zuu6FT1rvuaY/8VASKlTQVBFc3+dxNAMvh5SAY1hkECNj8OCaxJezFF0Gm
	 zcxmcU5v4AcWovw5rPQw7gcMsjjQXbp2SCfYaZqEQi+l5NNxgqENOX+BoKkcOnncP+HZN
	 snp1NE5tsfaYyMkCsfRKZ9ISBq0Ih0ADk6PQ8Aop1kPGoS7tkuZHJDVgsXFg34h9xfsEf
	 u0jLauy2AP/hMbigwX+h3tXwjsbXECT++wtnnpKFzCfw/afQv0X/OeRN75rVVDGdkag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XbzyNhykeZdM6r9YnQuYnqbR5xqwYYWKQUIYmsORAwY=;
	b=5lv/iJ1ryXGxtTI4pnTElpCl2cmeuvDPo3bMKxC3xm8acqaBUOD+sYl8EoeE612mxVGK
	 Z2xLbK/l3rfGp9mIcydoq/Q7trmXxR0jKmi96AK53+gM+sj4LtQdmz0mkLllO0RVCw9in
	 Am5oTN1/NKir6LRkWxTsJkynAhWdWw9kw9SbhWFJjj7Y31XMUUwhQPrXT/jj05fxs5tLo
	 CcSp4XA7T715NI5cdVeycthZhES4P0RNA85T9vIGTI0yBwMSecJs+bUf+5Qq0TGeZpohL
	 ByHjuBrGIcZnBMxPwckET48At2IHgyzHZqDp2Nljl29uiq2G8lmue+TnPp7lN7omR/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q2lRxc9H;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18764606A331
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18764606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q2lRxc9H
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-46dade0d7cdso384835fac.1
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486804; x=1798091604; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XbzyNhykeZdM6r9YnQuYnqbR5xqwYYWKQUIYmsORAwY=;
        b=Q2lRxc9HoewEyFsNCG1+vtEF5M3nKCECgEodAX8Uco88d2QzGuy8QJ2vYrRL57uFaE
         Qnz+xCHU8+Vdand1XGeL9CM6TROAJcEJNzmwORwK+PiLskUk2YbX5xeqafleff/cxntv
         9uA7utJgD8izIMyhcqhCvQll7VkGshZSMftl+8n75CSG14o4e36so4MphOlPGNq6Uo/Y
         YZv6xAyGMQbdaxyCibQ6O6RHc72LzMYq9SAj4D1/qUyN8UxF9R1sRcKwWTqhm9Icrk8f
         d3tVDLQmoJbTt1vSHbja0LE/rhrtTSOHU7kiJkc9oo4kJ6oNkq511FTfKb21wm5aPKp8
         Wygw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486804; x=1798091604;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XbzyNhykeZdM6r9YnQuYnqbR5xqwYYWKQUIYmsORAwY=;
        b=WZxXY0Xl/RKx6hmulMM6M6Lo709Y5m2byKYNZp6ri2ZFjnJ1f6KIK0H7vFR+m319fe
         sO5mVBG8YPSYA643vUga13reBLpjLS0hAVm6T3Ek8Bo7S/3GzCDbvY5mRYIJL7VSN0gB
         lQp+uYczGvFsDnP3tGj63mBkjW4qMYnR6KTN21R2FLVyQBJN8Syf9DqVhD5EEEMa2al4
         spBufKekny3+wNK0gxY+ZDOdmvGMG3CxcdcBpjpIuZi1DJFuXhP0985i1WthMPCnNhWz
         +N8KQvULartkppX3MPg/opzwbEH0Oa/13mNGKrK55sEt/W85OLX0HARYPeb5QoXIfFVW
         lrzg==
X-Forwarded-Encrypted: i=1; AL+hErEi1ZXPl7uMu023vs7b5e/cHurE0kTbWjARvoATc5WqWxHl0Jz3Z6rSP+8hVPfp+peZbSjMYq68C9Se@vger.kernel.org
X-Gm-Message-State: AB4q+uEi+ZjrnHM41px7/imfABHmxeRoCDHZwaRiKYzTLpOd8ieWpoHH
	sziQmEvbu9GY/wFKAf8e+ObN4gcBVLzwvqg9Az2r8PvjmVHo5/PGUkyyVlQCrEqcuvK+JX1jwPp
	h+JBaYHbZvA==
X-Received: from oadwi23-n1.prod.google.com ([2002:a05:687c:2357:10b0:4bc:4be0:8187])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:c256:b0:4b0:8de:1753
 with SMTP id 586e51a60fabf-50c8f79b7a7mr479377fac.38.1797486803736; Wed, 16
 Dec 2026 21:53:23 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:25 -0800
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
Message-ID: <20261217055226.1748829-11-irogers@google.com>
Subject: [RFC PATCH v3 10/11] tools/unwind: Decode DWARF CFI in target
 endianness in verify_unwind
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
index e249a5917744..247a08121939 100644
--- a/tools/unwind/verify_unwind.cpp
+++ b/tools/unwind/verify_unwind.cpp
@@ -614,6 +614,7 @@ static int verifyFile(const char *path, const VerifyOptions &opts)
 		errs() << "Unsupported architecture in " << path << "\n";
 		return 1;
 	}
+	host_set_target_endianness(Obj.isLittleEndian());
 
 	StringRef eh_bytes, eh_hdr_bytes, orc_bytes, orc_ip_bytes;
 	uint64_t eh_vma = 0, eh_hdr_vma = 0, orc_ip_vma = 0;
-- 
2.98.0.rc1.299.g237ac43ce3-goog

