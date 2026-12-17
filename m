Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486764;
	b=au0urwRgsqKgj9SSkFApXSU1BsVjJniCUfBBKiR2HSnr1hD1+BIH0MAnpZeaqSbu0oXd
	 oi95dw1P4qagSb2/+6+EPIJG6nf0W0YDcZz/G/rudIS6Uw/pHL/Nsjef/HKKB85kcPn+r
	 5J03fBiLN4vSlQOO0T+SOH97UCH2dM+42H0nyMbX7dZiVd/Qte33chW/dot+2Lw2c51ZP
	 UluhGgr1gyIlpALZnTEQFAXnsW3hx89KtlFpKGJFd5M9b+BA9fTmEWQ2rzKVtKMFOnztg
	 sbIjSmQs4rTwrA3G9KlOUknNFBaOofyYylR3ZxfdUF/l7YYBks/Qa52xv9Sw5OExHow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=R02/y77H3oVMrEjgwVjthzcmdijfpfQiowiqBC25gfk=;
	b=VVvEha0c7+gff7Q19qt8yPBNRMpkEVNso7kjRfQPuvukFL3SMNtVIvkTVOCuMKCjOfUP
	 2JkUIMUfVBo+l+kY4U/d1khyAfRLhWpO2dICDKMubq0Kf/cb8K1/h0k/I730HN8Dp/VhZ
	 nGHB5pdCSFRazOHipx/YE3u+NARlpWxn4F78FB5Ga78hnkqI99Bacp4oDxeJE1W2F/1sq
	 fi3fCGUu2ZvJRosMY7uUe0Bii7TPfdkwu+LaV0i+6irnic3/PIMeAI2kfMYWxEc0zvuR+
	 s0GV4Lq9sS5jr9nluHvuzBrlt2c/8rwTHzg7Rl+YKpyaqcgjjwBTNzlOd1z1qhqm3oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DGFpXS3u;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B39C606A32D
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B39C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DGFpXS3u
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so418054eec.1
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486763; x=1798091563; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R02/y77H3oVMrEjgwVjthzcmdijfpfQiowiqBC25gfk=;
        b=DGFpXS3u1XKGfGaNNcUMdr7HEZWsPzKvIDLg2Vmubfv7xlXBBxIjig5+Q/zGCb8ivo
         8WvF3xqM4Zd+joaFYXFq0whiWFwAfeESCCH7SeNohZvqMFNCXfq2/+3rt48cnQKHeE6f
         OMDUUvs7zbvd1PDMObk08Pu3rr9rn0XTt5yLd/5G540VsGiW/I7LjnfgCyZUq/EK+EhO
         87Htf4v3DdODsa9cr3uDBA7gSbnaxteCPOARxdJdmAs7iPVrZIEYSph4ZuhCUmQebFHL
         FgsE0kxbbuY+tmYXrF7v6OW7xchpayUrp8wJNXoA1Lz4IePcMlZxzOXXh17h16IH9zvR
         6/6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486763; x=1798091563;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R02/y77H3oVMrEjgwVjthzcmdijfpfQiowiqBC25gfk=;
        b=ZH32VBnElvqgxvmxW3Me3DZVBebY9Or1KN6TKoJi4ulh9cxxS7KQjDNJGK4qTBQkRE
         /xN41x+xz4hemAFdeC84rxs1dCf7HXztht9xMFrQBnY7kwG4gaPRI2+ckaAS68IjLA4v
         98cDC+QGqmd3+xoAFJvFkOilZ+nRngfLubOGcgjqzxgjnu9lf3v/yBf/llZu3a7EO8Ol
         d/WgDwoPBhlGTBULaGasyj4Qvx7lRJWzPWma159AhY+oGHycAIhi7TLZRtAN7oETIR3u
         hSs8GhY/Rw2wz32+puVqn+XKVwNXmNn+QjlhG51tJELfLP+GsCeb9cR+PQR6N77+EKIJ
         blsw==
X-Forwarded-Encrypted: i=1; AL+hErGn8wm87MXObhlJM9gI/2Jpjz+veRUFZgUyxDl43hbx0Vxw0ILSi/A1jQrb4Yhv32ti8GVy0ueMK1RF@vger.kernel.org
X-Gm-Message-State: AB4q+uHqOwpcYf449+SZkNGGeCoHQmZ09jkc4PEAs6eyGztC9L6GwrGe
	UiQSFZp/OM3UAuFZ5LGQ/O4Ovo/ILYsHn90yJSCgBzcDqgKhYZhbV4MxHzYTX5DpJBvSjh/S2Ec
	5YjTdgOKA/w==
X-Received: from dycrt16.prod.google.com ([2002:a05:693c:2d90:b0:386:b4f1:dab3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:60e:b0:389:a368:7ef6
 with SMTP id 5a478bee46e88-38a725859bcmr879107eec.8.1797486762694; Wed, 16
 Dec 2026 21:52:42 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:17 -0800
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
Message-ID: <20261217055226.1748829-3-irogers@google.com>
Subject: [RFC PATCH v3 02/11] tools headers: Add linux/nospec.h copy from the
 kernel sources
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

Copy include/linux/nospec.h to tools/include/linux/nospec.h (using the
standard /* ... */ header SPDX comment style), include
<asm-generic/bitsperlong.h> in tools/include/linux/kernel.h for
BITS_PER_LONG, and register linux/nospec.h in
tools/perf/check-headers.sh.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/kernel.h |   1 +
 tools/include/linux/nospec.h | 149 +++++++++++++++++++++++++++++++++++
 tools/perf/check-headers.sh  |   1 +
 3 files changed, 151 insertions(+)
 create mode 100644 tools/include/linux/nospec.h

diff --git a/tools/include/linux/kernel.h b/tools/include/linux/kernel.h
index c8c18d3908a9..e0108edc2251 100644
--- a/tools/include/linux/kernel.h
+++ b/tools/include/linux/kernel.h
@@ -11,6 +11,7 @@
 #include <linux/panic.h>
 #include <endian.h>
 #include <byteswap.h>
+#include <asm-generic/bitsperlong.h>
 #include <linux/container_of.h>
 
 #ifndef UINT_MAX
diff --git a/tools/include/linux/nospec.h b/tools/include/linux/nospec.h
new file mode 100644
index 000000000000..a9a0bbf0538c
--- /dev/null
+++ b/tools/include/linux/nospec.h
@@ -0,0 +1,149 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+// Copyright(c) 2018 Linus Torvalds. All rights reserved.
+// Copyright(c) 2018 Alexei Starovoitov. All rights reserved.
+// Copyright(c) 2018 Intel Corporation. All rights reserved.
+
+#ifndef _LINUX_NOSPEC_H
+#define _LINUX_NOSPEC_H
+
+#include <linux/compiler.h>
+#include <asm/barrier.h>
+
+struct task_struct;
+
+#ifndef barrier_nospec
+# define barrier_nospec() do { } while (0)
+#endif
+
+/**
+ * array_index_mask_nospec() - generate a ~0 mask when index < size, 0 otherwise
+ * @index: array element index
+ * @size: number of elements in array
+ *
+ * When @index is out of bounds (@index >= @size), the sign bit will be
+ * set.  Extend the sign bit to all bits and invert, giving a result of
+ * zero for an out of bounds index, or ~0 if within bounds [0, @size).
+ */
+#ifndef array_index_mask_nospec
+static inline unsigned long array_index_mask_nospec(unsigned long index,
+						    unsigned long size)
+{
+	/*
+	 * Always calculate and emit the mask even if the compiler
+	 * thinks the mask is not needed. The compiler does not take
+	 * into account the value of @index under speculation.
+	 */
+	OPTIMIZER_HIDE_VAR(index);
+	return ~(long)(index | (size - 1UL - index)) >> (BITS_PER_LONG - 1);
+}
+#endif
+
+/*
+ * array_index_nospec - sanitize an array index after a bounds check
+ *
+ * For a code sequence like:
+ *
+ *     if (index < size) {
+ *         index = array_index_nospec(index, size);
+ *         val = array[index];
+ *     }
+ *
+ * ...if the CPU speculates past the bounds check then
+ * array_index_nospec() will clamp the index within the range of [0,
+ * size).
+ */
+#define array_index_nospec(index, size)					\
+({									\
+	typeof(index) _i = (index);					\
+	typeof(size) _s = (size);					\
+	unsigned long _mask = array_index_mask_nospec(_i, _s);		\
+									\
+	BUILD_BUG_ON(sizeof(_i) > sizeof(long));			\
+	BUILD_BUG_ON(sizeof(_s) > sizeof(long));			\
+									\
+	(typeof(_i)) (_i & _mask);					\
+})
+
+#define __nospec_ulong(x)	((__force unsigned long)(x))
+
+/*
+ * ternary_nospec - 'cond ? a : b' as a data dependency
+ *
+ * Unlike '?:', both @a and @b are always evaluated, and which one is
+ * returned does not depend on a branch the CPU could mispredict.
+ *
+ * @cond is tested for non-zero. It has to be a value, not a test the
+ * compiler can turn back into a branch: if it has seen the same test
+ * before (e.g. an earlier 'if'), it may fold @cond to a constant. Use
+ * ternary_nospec_eq() for equality tests.
+ *
+ * Architectures can provide __ternary_nospec() as a test and conditional
+ * move.
+ */
+#ifndef __ternary_nospec
+static __always_inline unsigned long __ternary_nospec(unsigned long cond,
+		unsigned long a, unsigned long b)
+{
+	/* ~0 if cond == 0, 0 otherwise */
+	unsigned long mask = array_index_mask_nospec(cond, 1);
+
+	return (a & ~mask) | (b & mask);
+}
+#endif
+
+#define ternary_nospec(cond, a, b) ({					\
+	BUILD_BUG_ON(sizeof(cond) > sizeof(long));			\
+	BUILD_BUG_ON(sizeof(a) > sizeof(long));				\
+	BUILD_BUG_ON(sizeof(b) > sizeof(long));				\
+	(__force typeof((cond) ? (a) : (b)))				\
+		__ternary_nospec(__nospec_ulong(cond),			\
+				 __nospec_ulong(a), __nospec_ulong(b)); })
+
+/*
+ * ternary_nospec_eq - '(x == y) ? eq : ne' as a data dependency
+ *
+ * @x and @y are anything '==' accepts, and are compared the same way. The
+ * main use is checking an object's type before treating it as such, e.g.:
+ *
+ *	return ternary_nospec_eq(file->f_op, &socket_file_ops,
+ *				 file->private_data, NULL);
+ *
+ * The caller then tests the returned value, never 'x == y' itself. If that
+ * test is mispredicted, the code that runs speculatively sees NULL rather
+ * than an object of some other type. An earlier 'x == y' test would also
+ * let the compiler use one for the other, losing the dependency.
+ *
+ * The generic version subtracts and uses __ternary_nospec(). Architectures
+ * can provide __ternary_nospec_eq() as a compare and conditional move,
+ * which needs no register for the difference.
+ */
+#ifndef __ternary_nospec_eq
+static __always_inline unsigned long __ternary_nospec_eq(unsigned long x,
+		unsigned long y, unsigned long eq, unsigned long ne)
+{
+	return __ternary_nospec(x - y, ne, eq);
+}
+#endif
+
+/* @v converted to the type 'x == y' compares in, then to unsigned long */
+#define __nospec_eq_arg(x, y, v) \
+	__nospec_ulong((__force typeof(1 ? (x) : (y)))(v))
+
+#define ternary_nospec_eq(x, y, eq, ne) ({				\
+	(void)sizeof((x) == (y));					\
+	BUILD_BUG_ON(sizeof(1 ? (x) : (y)) > sizeof(long));		\
+	BUILD_BUG_ON(sizeof(eq) > sizeof(long));			\
+	BUILD_BUG_ON(sizeof(ne) > sizeof(long));			\
+	(__force typeof(1 ? (eq) : (ne)))				\
+		__ternary_nospec_eq(__nospec_eq_arg(x, y, x),		\
+				    __nospec_eq_arg(x, y, y),		\
+				    __nospec_ulong(eq), __nospec_ulong(ne)); })
+
+/* Speculation control prctl */
+int arch_prctl_spec_ctrl_get(struct task_struct *task, unsigned long which);
+int arch_prctl_spec_ctrl_set(struct task_struct *task, unsigned long which,
+			     unsigned long ctrl);
+/* Speculation control for seccomp enforced mitigation */
+void arch_seccomp_spec_mitigate(struct task_struct *task);
+
+#endif /* _LINUX_NOSPEC_H */
diff --git a/tools/perf/check-headers.sh b/tools/perf/check-headers.sh
index 76fc6e20096c..3e684c851a86 100755
--- a/tools/perf/check-headers.sh
+++ b/tools/perf/check-headers.sh
@@ -193,6 +193,7 @@ check include/uapi/asm-generic/mman.h '-I "^#include <\(uapi/\)*asm-generic/mman
 check include/uapi/linux/mman.h       '-I "^#include <\(uapi/\)*asm/mman.h>"'
 check include/linux/build_bug.h       '-I "^#\(ifndef\|endif\)\( \/\/\)* static_assert$"'
 check include/linux/ctype.h	      '-I "isdigit("'
+check include/linux/nospec.h	      '-I "^.*[S]PDX-License-Identifier:"'
 check lib/ctype.c		      '-I "^EXPORT_SYMBOL" -I "^#include <linux/export.h>" -B'
 
 # diff non-symmetric files
-- 
2.98.0.rc1.299.g237ac43ce3-goog

