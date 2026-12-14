Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291435;
	b=OC8tI/hdt12cnurg5xgFK4YtP+tRLKUtAQNcHrAEff308k0/RmuX/A2KaF4Q3P1O/nPB
	 Wbs4z089DYue5NTlVnWVLVtYyYbiQBynttt7ntzhRK0dy0qVUUlEktk/WhQ1N6ct0fDo/
	 2G281LpaZ4yiI/OGLEYXaxU8tYditMyjnk513MleQskKGvDDuqjuSWGGanXuCjj9eAkC0
	 NlOqYyV3GOHMS+5CxlLkf4z2TQTg90TGQ5V/tmRjhZOj8W5fgPs9+rTqNmy1AWWrnosFl
	 W2HWH2pjws5U57eQ0n9wH/BwxrcqGVqtrQ900BobfT1gckLjQHR+nLLNSN+PrFF67ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QaZM27MAIjQEVQamGHsqmp1tfSzNd6tBL3xOB45B+jM=;
	b=D/nMbtsn0QhuKBlpgZxKO+Ct4EkW1/0MAPKhtL8oXgd83fnvPg2nf9PUlNVS+dn9k1KQ
	 P4rL0TWbSVsB1LarEfuEbPQmsUC0dbt5tSd24D6AM2UNOkKuSIaYVLVVzrSHcfuZceZ6k
	 KM87l9swerEEDui/j35yczh6NStIBGcMGiMTZii5gVisR2PtRL34YGKJAzINce7wnTsxG
	 7k2ApmayGZN73PRSwOzb/c/w2z21Zte+2UdMknEMX3Yl1t/vxFcWKq6GWsDFxDXyestoR
	 0Ze9lJD3hIeb+Umw9f6HoeoYFrX8U/HsKghBaW4WP0thHXpSkYBM1n8FSAkXiLkYmDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MLZEfCMd;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A23760A2627
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 23:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A23760A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MLZEfCMd
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86441c37a0bso103946a34.1
        for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291434; x=1797896234; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaZM27MAIjQEVQamGHsqmp1tfSzNd6tBL3xOB45B+jM=;
        b=MLZEfCMdB120rD84oDFuqojecymliDb36Xi8UzGBfqsiGTN9A+1WZYvFskY0tkSdJK
         QcsIm1fcKnZI89DRcyyunGfK9QAKU+HTKmyuRBsOoKYT2ZFD7EAxqTd2BQoAdRKyuUUe
         KnzMtAzcv8u8kdTJKZqtIGoDMW3uvcM3kgZXWqW5oJsMcU7fe9ibgWoyCKAdxIU85mnO
         08hx4QIKtzYsYoJZZimZvxkkABWlg54rOcTb6uzcOMPCTFf2quLwuukcEsEo6bgTbZ0c
         fgBByRL18hsx567kz+natOf549//fGEMRV6wFpF7Oy4VB+ipTD3PVoli4fJBePWTsv1m
         XTOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291434; x=1797896234;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QaZM27MAIjQEVQamGHsqmp1tfSzNd6tBL3xOB45B+jM=;
        b=YJ+6QkjhoR+ryJa2BzGQIT0jJiJyJg5CeQvIA5Vn3/7lFulfc5OdIAu09miHwH0kpC
         7nqC9zglIiDnMhcSt7juLLmrE36oPhyy49JXFfpl3mNs883/f9fzgjmILVopjAqqzQiX
         UBHD4V6m9C0AtaJ91eCotIeY289madNQ2hoizVit7NdhqcYbmA/KKQBTzayJChUpJy9T
         5wrjAaUSIiMQW5RjwGexahF2OaV21efIsi1uDVIwwgNQonJerX1SoFzJLlBZRP631jqG
         K1OejiSCaZzTPa/VFAUWY4fb1Pfmp5K09J9T+/MuX0KWjTIzdo6wU/tLfnw8DM+z6a1R
         zVng==
X-Forwarded-Encrypted: i=1; AL+hErFMO3dYOOtNDkOrvMvltg+0n+Yra8v7B+f/GD8vR4k5uWej3AiAnkjYJWgU6JVrRG18BD3nkN7LVc8S@vger.kernel.org
X-Gm-Message-State: APuU4Z/I3Kj+nlMQTCUpQQjDCEeTevvHSqluEVNexyvo1nQmPStHpsoI
	eGmvGjv8d9oIhfScvxgZ4SSTJt7v/9LxGxNv/aDLQ7pLwV7G/YUXm4kZoe2xoBPBFR0UNZJ6nGe
	0HXLBWh2UvQ==
X-Received: from oobbr21.prod.google.com ([2002:a05:6820:1a55:b0:702:d6d6:74d9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1396:b0:71a:ec65:1cbf
 with SMTP id 006d021491bc7-71c623935cfmr7266644eaf.24.1797291433872; Mon, 14
 Dec 2026 15:37:13 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:26 -0800
In-Reply-To: <20261214233628.2800829-1-irogers@google.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233628.2800829-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233628.2800829-14-irogers@google.com>
Subject: [RFC PATCH v4 13/15] selftests/perf_events: Support s390 in
 unwind_user_cfi test
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com, acme@kernel.org, namhyung@kernel.org, 
	dylanbhatch@google.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, arnd@arndb.de, linux-arch@vger.kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, wnliu@google.com, 
	Ian Rogers <irogers@google.com>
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
index 0a6ccdf29683..d67eea2346de 100644
--- a/tools/testing/selftests/perf_events/unwind_user_cfi.c
+++ b/tools/testing/selftests/perf_events/unwind_user_cfi.c
@@ -457,6 +457,8 @@ static int cfi_clobber_fp(int x)
 	register long bad_fp asm("x29") = 0x13579bdfL + x;
 #elif defined(__riscv)
 	register long bad_fp asm("s0") = 0x13579bdfL + x;
+#elif defined(__s390x__)
+	register long bad_fp asm("r11") = 0x13579bdfL + x;
 #else
 	long bad_fp = 0x13579bdfL + x;
 #endif
@@ -510,7 +512,7 @@ int main(void)
 	ksft_print_header();
 
 #if !defined(__x86_64__) && !defined(__i386__) && !defined(__aarch64__) && \
-	!defined(__arm__) && !defined(__riscv)
+	!defined(__arm__) && !defined(__riscv) && !defined(__s390x__)
 	ksft_exit_skip("Architecture lacks Minimal DWARF CFI user unwind support\n");
 #endif
 
-- 
2.56.1.987.g2ec0ab4260-goog

