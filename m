Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486803;
	b=alFTCdFIzxZfL0FiuMLCSVMSIECe39JygNF2vCn4/6A1N9dBlWmbHJXAifEhUPZd8as7
	 YmhktsJfmjxGjXjmI/a1WYd1x6b2CqcMilohOgseP6G3dp0Th1L1WSgY1QP5hz12n0ICy
	 TmmPfuD9OMBWtADyEYZncklUF/vPbSTKJCJ4RpqJcce8P2/LosG6XN94GUiSFYEI/FNVI
	 L4Ld/UGd+O5xQMfxcn3/Qbup38VwwtzqGWnpKdhQih8G+sQOZeqNQyCNVniLBbFaRU2uZ
	 dukQL7WftmbbaJ+6SlULVeKaYhPI4j15ebyv9tLNDne6rWcMVX1DgiO86CcsssVMvSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=IjIbV9xks2DRhRSrlUg7Si/SEzLrMrMQ0yWwd7mcRf4=;
	b=jcb0ksGA6iIrUr+KRwCqSUyz+xmI0xrcmx66EjAauh2/UcBZMh02CdFSTzU/7us51el6
	 Ju7g5QL9Gx4DN+ro0mDJErGWIvXBT7/O8GlT/OUTdHuO93mMNfUo2b/9ovc/5K07SHt4g
	 aXbaRz2eQuOavFuqc8N1UwD3Yx4EhVhrDdJEd9yQZgPFFurVFN7Iv867yCk26GRXsgz6x
	 qwCjo7Jk54NbTPIWHDspP9nxUrxa3bxIFfFqRrpKTPzmYe66WrP9pltQGrR6vs3G0vD7M
	 mmkEiyPe8UxdvRSCn/JznnTxOIS0WF7iUajCzHawf/opA1WbSp7BdT+zdx5jdgmKBow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiFCLaPg;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0F5606A33C
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0F5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiFCLaPg
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b587df8d13so146800c88.1
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486802; x=1798091602; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IjIbV9xks2DRhRSrlUg7Si/SEzLrMrMQ0yWwd7mcRf4=;
        b=YiFCLaPgEuSQzlxPSMB6xqFKvHGKhj24BqPvY0KrKM44ZQDk8yX1a6Unf2QGfdXLgG
         310mPdQ1ujANDWPI8txQXXWIb4/4NPjBT51JNxeCrorf4uEJzIR9noPQq3BG320nvT8K
         ABRUQR7NAPkI2ykj4ibz3rqCvrRHwAUjzO5ql8s3pPOYMqyCTs5qOc4mmiQWBxAc5vlA
         Ryii9ZGyjpnG2zsLOTFU25YC4Pt3TEQm2+U+geENfnNNzU13zq+BYRGDh4p9qVqAOH2K
         7jCjfBLnuC8uIPw4AcRrWDnErcZWzErqZYjdKBSIxwWmckY4bhNgW0HnCJRBAtjUAlN1
         czXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486802; x=1798091602;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjIbV9xks2DRhRSrlUg7Si/SEzLrMrMQ0yWwd7mcRf4=;
        b=W+2qZq9RNDwE4LSDX784n/gu0gENTcFeZCGn2AK+dbGi4FRyxEq1uewCowyCbejb8j
         x4hBwC7Ih2DBto7PiB8BucsPr7/hg4PAGEXweqdJhwrxtgWL+3a3+FHDxMvzVl1H5rJG
         mziAy5yeI62jUYZXBXpzi+2Q3KfU0ZGmELu4CVxAVRt+pr4/bCoAo80QuT2J6gF496rP
         1YxkLL5wYe1Dt5V9h0/gDXCxz2svQegRHBDDomrnw9ls4wWz8/7i2NFT8VD0K+7E47rm
         6s/zB/J+8OoRIi2gmh9hRQMBxkVmZTwJ2n7CmupGPNQ0Y64wtupBVRTokReFgE3Pgmm3
         gLHA==
X-Forwarded-Encrypted: i=1; AL+hErENBDmAX/8a330ftxoZ7Z+raK6+6caTBMvbBsCDHLUUxJBQbJIMin+510tv1eDJssteh2M1OzXVedUP@vger.kernel.org
X-Gm-Message-State: AB4q+uHC4mNa6+VLpXczAp2ChkiDjuIldn/ScmXzVOSYdG/64PJTsXSu
	fT0MqJddecvHwwsxpRS1+x7ufP0x1JoV/B51TVPu2AW2m8H/ImHUlY3FhJc+Cv2S4sRY2B7o24l
	9ML5iU53c6A==
X-Received: from dloo7-n1.prod.google.com ([2002:a05:7023:a47:10b0:1b7:716d:d47e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b195:20b0:1b5:aa3f:5eda
 with SMTP id a92af1059eb24-1bc0a9dcc3bmr687314c88.13.1797486801494; Wed, 16
 Dec 2026 21:53:21 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:24 -0800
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
Message-ID: <20261217055226.1748829-10-irogers@google.com>
Subject: [RFC PATCH v3 09/11] MAINTAINERS: Add tools/unwind/verify_unwind entry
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

Add tools/include/linux/unwind_dwarf_cfi.h and tools/unwind/ to the
DWARF CFI STACK UNWINDING entry in MAINTAINERS.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index efab106fe510..f3375a6beb4a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9495,7 +9495,9 @@ S:	Maintained
 F:	include/linux/unwind_dwarf_cfi.h
 F:	kernel/unwind/dwarf_cfi*.c
 F:	kernel/unwind/user_cfi.c
+F:	tools/include/linux/unwind_dwarf_cfi.h
 F:	tools/testing/selftests/perf_events/unwind_user_cfi.c
+F:	tools/unwind/
 
 DYNAMIC DEBUG
 M:	Jason Baron <jbaron@akamai.com>
-- 
2.98.0.rc1.299.g237ac43ce3-goog

