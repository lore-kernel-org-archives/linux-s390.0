Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291598;
	b=O198AOJP+0csZP52DSLv7Gx8G27Tstn+F3wP4FPZ1v+rH4HUwXfWuXqxZXeyYIfgH9Y7
	 7bk7dTlL4qahk3diKruOC0ks+qnPRizDo0+WMdypSDzWZtq9jfSYLBm/mCnNG2cKOCv6b
	 4TH+Rt6AgtqhwEtNMRYh+WlCJdoPx/5ZKsg7oIsNaPgsGK+nlOuzRl8WnCT8BKHbVQnlo
	 XAj8M4xesssCp+vRU4IdvugXQNvfhLgcMLIpwBGkCGDFTsYgRelE3Mo35Ybe9D31ZEVta
	 t6elwPusN9Dus990gVjMozHnJh/M0IFe8cISLtIteviKbiicrsMfPw0PnAu9yxm7Wcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=vlc2//h9pb5GaelrEWxcVnclL+QrsHlzENUWkUx8w/k=;
	b=KNGhdxRqxpER6qFA1swAXztp80WxWmCkeKneNmxWGHNbP9cU+ElDSSYY8zM8xovP/k9S
	 qwUTpMHS81WykYi2Dgz+7n1kDxp6ssK1+3dBzPMsSPEXJHfPNu6dkaVsfyuqVaV520O8q
	 wwUzmMk02/xMGDogKEqV0C3URDkgDxig9Sa5HwnwaIr2rYyRmjeRxWKnmYc2wmoNg0w0b
	 6HYkbME+cELlJ2gszfKrcW1tvdFLpmlu/aZvk6w00yetvwJYnfLAe/a9dEVJR2+d7QziF
	 wNZQoxvKmiQvuDjNHheVMzerMmJJug0SPHZi6zkoEH9LLgRaboCyU7SzuQxaHdiuaSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k7XVUYYQ;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90340606A699
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 23:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90340606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k7XVUYYQ
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b6202bd4a2so461187c88.0
        for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 15:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291597; x=1797896397; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlc2//h9pb5GaelrEWxcVnclL+QrsHlzENUWkUx8w/k=;
        b=k7XVUYYQsYNosr5OZ0Cf4YXRFXt3qLa3odGGza2IWwSE+F6JGzHaZe+j3rvo6bu3g9
         5BhxlY3bjwdCDpgRghrUV6NSeC5LYbKrLwd0F/OIawIbcMsXRumqU+70/CfuCs8eQRbq
         r387o03vULCQzZcgA1L0T1fz6M2DchtF334lt8IVYaJj6axpJEyh3XnyX9B0cqQguHFC
         D97W+h0zetFThXiMyehQbYaf9r4c/3M08BeOsPq1QOMIS20pQ5xuvO7QjHUW0xfrBUHi
         kB1oEujYKHuWrJMXWNuit+A3Z1LaKTegzYQ7XBNMTd+BKpYHwohoWPVp5oDQLfqkmjy6
         Zo0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291597; x=1797896397;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vlc2//h9pb5GaelrEWxcVnclL+QrsHlzENUWkUx8w/k=;
        b=ZFS+OZVWZKYO+wN3Q0p6jCCAeBmMzHyDfNYAeVJvXxgv8G4QJjKtQrwOEVHQmJBvGc
         Z9ytnHN7Rc51yy1JlWL+q08K3DweNUwa468CQInPjaCHAkht/eByFh77t7Ai2kycTySC
         yhF1ADIU7wJFOiWlGTgieYuFG8YwFntuaubE77WR/fC3hi6caQios4e4sn06+a3EHPk0
         7j8KGyGmFWP4B3BZbjN90OMsrvx50Bm5G37HmGpSM8gM0ShoBoVbSP4z4ZRManpyjS8h
         XIBgUK8trRvtrtuE8EQdLQG8Lx1dbop4U7dmj9EFnyAl5GNgGLUWxx0KQj7wMDTjAnVe
         BOHg==
X-Forwarded-Encrypted: i=1; AL+hErH0ElFoofRQGaJWSM2Z8cahpOJC/OwLh8WrR07z1dp9ReoYI4hcO7p2hhOScFSd2iDiZEQdJb2Rtw4C@vger.kernel.org
X-Gm-Message-State: APuU4Z8ETrDSpmJKAaw1R8ea8BQJeM3+p0peGKMPoxY/vqfKTbQcYr/Q
	GbXwILyDcbVMiflzCWUK8aqoRVgMO0bW2X6BSer7g9mEeGlrxzsk7ocM097dR7NUjpChhBGUXhF
	Vv0oiaYsEVA==
X-Received: from dlaf21.prod.google.com ([2002:a05:701b:2415:b0:1a7:5148:9561])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b142:20b0:196:e2d0:129
 with SMTP id a92af1059eb24-1b783b2bfb5mr160027c88.2.1797291596451; Mon, 14
 Dec 2026 15:39:56 -0800 (PST)
Date: Mon, 14 Dec 2026 15:39:27 -0800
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
Message-ID: <20261214233929.2816999-10-irogers@google.com>
Subject: [RFC PATCH v2 09/11] MAINTAINERS: Add tools/unwind/verify_unwind entry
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
2.56.1.987.g2ec0ab4260-goog

