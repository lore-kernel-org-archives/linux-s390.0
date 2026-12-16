Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399193;
	b=W6gQ+D1ACmSAa+m8zI8Mwa1Ub6fdv+qyY2ykW392bY//sEspaZgUufXHyp7Uv6TNqO6t
	 ze1AmkmnD4goINvNQV6MmZtQAPJmKuN6qeDm9yriSPXMTecrb91rrAjquBXTYioliTcH2
	 lradwgct0KHxtcA/NOe57cHAVfW6hHvaVxf95wLxSBqi7UK8rK8blTs6O8TSq3++oY1gH
	 UrBA8yBc/3czwqVYeh9JU/2N7+IoEnRYlHWljowVq6f1ENOi8Y2zoIzliFGwZ6mzZDbcH
	 mv4bjyd6zz0MefnhAe1gGS6OqdrhWQXtxOch6g+HA7yLVOoyWkh1OPl7dbXx0rtSdBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Bmgaf8rqPMK/aIkokRSLZWU85FDUGJp5sOz5aObUMF0=;
	b=heldIJFwdD39ntLOGdBmjCh5VvkV3EqZD31wlcjXOd3U7UcsLTxE9DWhw5DH29lBKjKP
	 ozXn0p191fRDXAOnAXChgfcw4Lhfz9cGHTReq9/+OMJhYyBY73hTbIB5XrktTfZqoEMPA
	 D7BV3Ju8AEGSQ1T48WWyftxu68QGSD6Ed7OXi03uUa6vGpuzcAMKRUKbDj0J2m/yDxbO4
	 6ASRPHLlCoyHLGDDMoRfY0pUz5j32oKqDrgmydvqd8aPkF6QXDyGT3tSzlAA50dVaTvc8
	 kYn0M4dZW7Wx/xzVqufBNt7v1ux3TeVNRFVycc1Ak4495QuAbtHJJy5MFEIYwLd9wZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NqDJKZmB;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACCB606A339
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 05:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ACCB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NqDJKZmB
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso4491060eec.1
        for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 21:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399192; x=1798003992; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bmgaf8rqPMK/aIkokRSLZWU85FDUGJp5sOz5aObUMF0=;
        b=NqDJKZmBtcZCqWGD9DE13fXyG6ECIDzAmxiBUCIqv2rVNjEG7eoCSel+VHKoyOmpYR
         Kx/sInIj6CvMFEGlFaavBDmGbJ1qw/H0C1iTwkZssDfoZMfopZOGc60bFPGa49wMXwUc
         FiUCyxp79o35CKzhqQrb83mOIyAIYjtQ8vC4ebpfrRlG6xiL9YyPFWx8Br1LzzFCPR4k
         o+3F1V5++1lfqiuGWTwXpF96aXdJmlKpMYNOpvn5kdj8YzSTVVurR909W7s19zgQhs23
         aAAtGmWsGBkVeG8mvdpTeOdto+XlyFN5xTq2euglqL7B6HqFFZeaSAihhhLj1mZXcWWx
         2xUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399192; x=1798003992;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bmgaf8rqPMK/aIkokRSLZWU85FDUGJp5sOz5aObUMF0=;
        b=sGOxOaik1CSTeY3uHN+YlqMkRGfaZ/3PU/057QtCcu7vggccbw4cJ3QDHAAJvLgjc3
         XrbEheOg0Ea3J2v5rZa3lkU++lKl/3C1wRKPuRZy7PudcFOAHVn3TRt+2iwxFlsPKGXV
         NVgkcp66eKnfmJjArZlLOcp5tb6zHkdyizZYa3GlpC71cp8H/tlWZ42lPKORwLwIJVGn
         RPIFQgVV9qF44w9O/lupamXgh4Wn+uQY4lc30xpZcTXo/WQSCNN/lYbtpOlIYerXB61o
         TDty8K1Ysg7ZsUB+ulnQuDns+CclDOl0iXVzuCIUd2WNtDOThWTioM8xpJRG3rzb74lj
         8Pxg==
X-Forwarded-Encrypted: i=1; AL+hErHrZMU68uTRe0ntp2/DJjTXA7lyoHSPyzDjBCcKXCaAkCC3+C4//eDaCQqIVT0OiEpuulFye7Y3pXkr@vger.kernel.org
X-Gm-Message-State: AB4q+uHUDjP113igVvgWH4tpxv4tSK7nr0D3YoO93yN38/qgAZpiKHql
	4+fpJybHB1tQkRtave6NONlXHuuh8QxWIRCvWml7RTUCkrFLfKxrqq24wwf/rmwqk6hoBDqB2KQ
	xJSE72rxqbQ==
X-Received: from dybfx23.prod.google.com ([2002:a05:7300:c397:b0:368:2c6d:de10])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:4b15:b0:389:acac:40f1
 with SMTP id 5a478bee46e88-38a5780097cmr1460806eec.29.1797399192039; Tue, 15
 Dec 2026 21:33:12 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:27 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-16-irogers@google.com>
Subject: [RFC PATCH v5 15/16] selftests/perf_events: Enable FDE-less PLT stub
 test on s390
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Enable HAVE_PLT_STUB_TEST on __s390x__ in unwind_user_cfi.c by adding
synthetic canonical 64-bit s390x .plt and .plt0 stubs lacking .eh_frame
FDEs and clobbering the preferred frame pointer (r11) in
cfi_plt_caller().  This exercises signal-interrupted PLT stub recovery
via s390's unwind_user_cfi_plt_frame() hook.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../selftests/perf_events/unwind_user_cfi.c   | 30 +++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
index cc9bc8c732aa..3306bbb6a9b3 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -4,7 +4,7 @@
  *
  * Verifies that deferred user-space stack unwinding (PERF_RECORD_CALLCHAIN_DEFERRED)
  * accurately walks user callchains compiled with -fomit-frame-pointer across:
- *   1. Standard SP-based frames with the frame-pointer register (%rbp / x29 / s0)
+ *   1. Standard SP-based frames with the frame-pointer register (%rbp / x29 / s0 / r11)
  *      explicitly clobbered to defeat FP unwinding
  *   2. Dynamic alloca()/VLA FP-based frames (DW_CFA_def_cfa_register)
  *   3. 64-byte aligned stack-realigned frames (DRAP on x86-64)
@@ -164,7 +164,7 @@ static __always_inline uintptr_t caller_return_ip(void)
 }
 
 #if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__) || \
-	defined(__riscv)
+	defined(__riscv) || defined(__s390x__)
 #define HAVE_PLT_STUB_TEST 1
 
 static uintptr_t expect_ip_plt_main;
@@ -295,6 +295,30 @@ asm(
 	".option pop\n"
 	".popsection\n"
 );
+#elif defined(__s390x__)
+asm(
+	".pushsection .text\n"
+	".p2align 4\n"
+	PLT_TEST_FUNC(plt_test_ret)
+	"br %r14\n"
+	".p2align 4\n"
+	"plt_test_plt0:\n"
+	"stg %r1, 56(%r15)\n"
+	"larl %r1, plt_test_got\n"
+	"mvc 48(8,%r15), 8(%r1)\n"
+	"lg %r1, 16(%r1)\n"
+	"br %r1\n"
+	".p2align 4\n"
+	PLT_TEST_FUNC(plt_test_stub)
+	"larl %r1, plt_test_got\n"
+	"lg %r1, 0(%r1)\n"
+	"br %r1\n"
+	"basr %r1, %r0\n"
+	"lgf %r1, 12(%r1)\n"
+	"jg plt_test_plt0\n"
+	".long 0\n"
+	".popsection\n"
+);
 #endif
 
 static volatile sig_atomic_t plt_sigsegv_hits;
@@ -325,6 +349,8 @@ static int cfi_plt_caller(int x)
 	register long bad_fp asm("x29") = 0x2468ace0L + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x2468ace0L + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x2468ace0L + x;
 #else
 	long bad_fp = 0x2468ace0L + x;
 #endif
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

