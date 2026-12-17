Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486460;
	b=Xiqp5H4AKWp09HPrDcwRZiZGI2QSsETLw0RtAQARREPYje8bH5GfxK9rUGk9u/V15peq
	 DFqvKT5onqnQ06dHtQ/TJBmowCIfoRFlKugb8Mohh5bNlbSAG5VOoeVYojeQAj9/GuVQy
	 bi2dOO3AnSnV7oNe+5UjIt4J6LI/1ZUtgMAuKDQK+j1L4icfn0ReSbE/4xhU1iu5VfPMk
	 FEvash/Dhw14cIvJe3xt0lVWdP+XSEc0npHtzJVQdC3fBr1XgUln7kwcgZNIR+zLqiZB/
	 GZRczrEjCEyaESRNE4hT5Dhe+VApEGDMi2A4JnN0JX85jLW+MtqAPkv5h++KUoO8qKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=;
	b=wiFQ04qKjbh2Kf1/+aYqa29BLoo1NOMyFnBo2IpQXkxzfD7O8qC0TkNdPB8Hs8wTFla4
	 xlAJ/26E4ASvetJJk6ye9zdKxUA5Z3odh0u6rwZTzJH5Kn3kkmwZx3hov1sqUdv0zraP0
	 tKMeQMb7xAtBcvkWbx21WGI/UBtyg308z/AXSdpYKl7b5nVfh+SPCnd3u01Po2Wf9C4PT
	 6HG/heUGNmLrAKuLLvXe1s60kKOMusHq3xDib2/B+Zy5UtxHZEjno2MuYO6/r6vI9TGYT
	 JRYaIVBztKqrkqKApg01GAxCHpUXsy0Fn4FBq92mOcmgLbam4Mt+ESFiMATEaDSfrxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i90J4NEq;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76070606A333
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76070606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i90J4NEq
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f81059so288468c88.1
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486459; x=1798091259; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=;
        b=i90J4NEqLui6lThjSdTN3UfHXS995W+gTn2O2dt0OStEsahc0KoJ1qBz1DRm39dsup
         7z6K9w9vl47wdyx4Gt2ZAo3Cm9A23GEtifpSWTqIJxvSX+d03BijHiE+kXW+xkM1wItb
         pcRUD1G2XDxG+NSkTvAr9f95RNDKEFGLJdzPeKKIrPY3/NLhwIFoXbfwo5bBloOB96O2
         o99HSXcffesjRUB0mvhrKF26UN2qCkVIPuakBYjST3iGzR4dXw0xuTK7YkSCLBJE1neJ
         r2VKX04m4Cik/yhFtB9B4uIGvIrDLuaHzAnfrKJbKviC5rFgwP4nCHKBPk4wesAJ9RZn
         dHPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486459; x=1798091259;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=28K6Ws4afsiHSiSv7nKlz5PKVLlCgUFJ2GK4qgUXLDU=;
        b=G/nAVFsL1CgyLH+r8CquE+H9umuywsUHY7tN1382vG3MR7qdWcBWUsatg4RIcSX4zC
         rmdEAVJ3oqrciJVrDJnID091MjF9iU+X1cxiaHqH5th5JdXCfWuOB7Y7ifqwV07M4cXR
         vw228llNXaHFd3hgniufyZeys/+bMJFB7DiCMRmoJRerDUyhrvTXvUYJAXGexa2i3nHE
         HHnnRFRSyStniCPHHGZ7hJTwPz8K/OoIpRozDxyVtnh4/fVDINrTK22QDuGAn9NAxUin
         JTPY1/uhrK6hxFxCXtYW4x5SNdfoNbC35437u7E9U/PeGXyYTw6fACdO58ipUo8f3WxB
         Ty6g==
X-Forwarded-Encrypted: i=1; AL+hErEZfb8Cpi3jufFBJhGsHRBvJvjcXTcULP1hBJO3Bmh6UzDLik7vsm8UBp/f7FuA7Klr79vxUrcJw6zi@vger.kernel.org
X-Gm-Message-State: AB4q+uF2uEoDF/oZGzirVJ/waN4IwnzvREniM2DJKHi4wlQtdk5NUASl
	TanWpXATyhcIeNDtlSEelhDIh61fIHdZwDjRL1/c5h3ih3BrU4Dc+G5GUXV5hndeJ4Rs4d22xeO
	fiIm4pKTm3g==
X-Received: from dldz15-n2.prod.google.com ([2002:a05:701b:418f:20b0:1b5:55a9:d18a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:6942:10b0:1b3:abd2:2eb2
 with SMTP id a92af1059eb24-1bc0a41061cmr634533c88.10.1797486458192; Wed, 16
 Dec 2026 21:47:38 -0800 (PST)
Date: Wed, 16 Dec 2026 21:46:29 -0800
In-Reply-To: <20261217054630.1711222-1-irogers@google.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217054630.1711222-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217054630.1711222-15-irogers@google.com>
Subject: [RFC PATCH v6 14/15] selftests/perf_events: Support s390 in
 unwind_user_cfi test
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, rostedt@goodmis.org
Cc: jpoimboe@kernel.org, peterz@infradead.org, mingo@redhat.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	linux-arm-kernel@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, linux-riscv@lists.infradead.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, 
	borntraeger@linux.ibm.com, svens@linux.ibm.com, linux-s390@vger.kernel.org, 
	luis.augenstein@tngtech.com, maximilian.huber@tngtech.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, acme@kernel.org, 
	namhyung@kernel.org, linux-perf-users@vger.kernel.org, wnliu@google.com, 
	dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jens Remus <jremus@linux.ibm.com>

Enable the Minimal DWARF CFI deferred user unwinding selftest on s390.
The s390 64-bit (s390x) ELF ABI only designates r11 as "preferred" frame
pointer, so clobber r11 in cfi_clobber_fp().

The JIT frame-pointer stub sub-test is not applicable, since it relies
on a standard frame-pointer record, which s390 does not have.

Signed-off-by: Jens Remus <jremus@linux.ibm.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/testing/selftests/perf_events/unwind_user_cfi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/perf_events/unwind_user_cfi.c b/tools/testing/selftests/perf_events/unwind_user_cfi.c
index 217bf2051fd8..79620cb985e4 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -511,6 +511,8 @@ static int cfi_clobber_fp(int x)
 	register long bad_fp asm("x29") = 0x13579bdfL + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x13579bdfL + x;
 #else
 	long bad_fp = 0x13579bdfL + x;
 #endif
@@ -563,7 +565,7 @@ int main(void)
 	ksft_print_header();
 
 #if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
-	!defined(__arm__) && !defined(__riscv)
+	!defined(__arm__) && !defined(__riscv) && !defined(__s390x__)
 	ksft_exit_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
 #endif
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

