Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369454;
	b=bUdgjD57jTjAO9vWCcw+eDIIf9URVw5qwOTrsLBLlbU0slzZ6Ce/gBcWWjmlrfB/oz+S
	 SBzAjfSFxg6Cnwy5QwDRK/2qUthRjPd0+7OWqwt5HSxT092QlDPpMn0bzyKuah50sYQKG
	 69KwGaTMj9ifsseeN61ARaDajlCVF7pNbJT6upGmiUMXrnkUBmaDNVvxi0ECMuBm9Z9fY
	 yZHkWcakbDYBuu/Oml4VgnFLdiv6DWPEwmPE+7jyYfNocGMGbtZSwTEBcLN/v1FFi/M5K
	 0pSZnbsSosGhGHqWnVZxegvWfjVVTbx8XnJ7TFNXSsFsRVz1Bl9CmwnskcukalMsYXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369454;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=2zdkSpqYJqAMVYTIQ4ZKQ2AeSNwFaFz5e14AZwa4bYQ=;
	b=Ss8IRzq4eB8LcTyCj+VRatBkZ5Lu/H4en4yWnSXuwCxIQ02cUXyLbQ0Db02oRJjNztnI
	 uT8Dno2QCJZTEcGmx054vBxSLzsHEDqUVN0a9ntLWaLCgcvQ/v7+38M9fhOBdQDdBYm0d
	 k21kDoVe4IkF7TKiIwjNnNorfAGrXGbnrioc6WRSv0JKtN845G2o1eHqJzdl11KKZusnY
	 7mGiblrLCkzjRVCU5+DwI+axCKOq/9vtASpRpM4ur6TAsiS6YPvRcLOjmRznBjvhXxo9P
	 4cAvaDVJFlWybSO8uy3fHBlrb/PkYqZKAizeGlj42NE/6YTp+00uFOcagyfh8OIx+xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FPmb3o6E;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="I/Zxn/KZ";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F172D60A2613;
	Fri,  4 Dec 2026 07:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F172D60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FPmb3o6E;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=I/Zxn/KZ
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2zdkSpqYJqAMVYTIQ4ZKQ2AeSNwFaFz5e14AZwa4bYQ=;
	b=FPmb3o6EO8sxfPofGI646mVNhpzjpqnAjGtKyej71uXIrQhwzyt5Cb2S55XTkw1YU6QR31
	8sodCc7j5ySG68b+H1LsSJh7P+IOy+xRBIq8DcoYiZZlfGoriPLbm+pEZyoG5fe4cR5mzY
	NMstGT0ofXJBLfHnQlSDtVSMAOm1+0ChrUOAxdZInj2rZ7yyqbGWrtzBtXrn9C2z0JaD5r
	hbkqy/vemeCsL9/LOzYKpNi690e6iBRxLPxx6Fe9tUganH3Dg8KgoyuVKydVIu/nRR5iN3
	0+bVmlcdVLArD1+ZsGi9FFNewQtZvw1lruXIAivI3mE3/+wFmJvg4ZuU426jCQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796369452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2zdkSpqYJqAMVYTIQ4ZKQ2AeSNwFaFz5e14AZwa4bYQ=;
	b=I/Zxn/KZr41/ExQKYDoR8YVGwyssuSm/bFKIrdzJWBECxZ1CLjLjYFXTw3n3UGjU0mF1Mw
	Z6AE5VtoZwil91DA==
Date: Fri, 04 Dec 2026 08:30:36 +0100
Subject: [PATCH 9/9] vdso: Drop the old inclusion machinery
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-vdso-generic-include-v1-9-8f4ed31bfbbd@linutronix.de>
References: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
In-Reply-To: <20261204-vdso-generic-include-v1-0-8f4ed31bfbbd@linutronix.de>
To: Thomas Gleixner <tglx@kernel.org>, Andy Lutomirski <luto@kernel.org>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-csky@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796369447; l=940;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=IfXcrhU1ofRFzs4gxXq+r0Md0wfWBE8lh1+UpnK7xfI=;
 b=dqQGpccIvixgvbjlHLDVKqWaHFEnMGW3O6QTbl/zh9wEbHIYe8q6lHFtMa9vndqA5bFGx0wQy
 hbWkGIRoc0yDKUsBM8p7/FgJNX9XZ5K8XJUkCG0dYWTbiK31irLZTk8
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

All users have been replaced by direct inclusions.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
 lib/vdso/Makefile.include | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/lib/vdso/Makefile.include b/lib/vdso/Makefile.include
index cedbf15f8087..25aa53cfdc3b 100644
--- a/lib/vdso/Makefile.include
+++ b/lib/vdso/Makefile.include
@@ -1,11 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
 
-GENERIC_VDSO_MK_PATH := $(abspath $(lastword $(MAKEFILE_LIST)))
-GENERIC_VDSO_DIR := $(dir $(GENERIC_VDSO_MK_PATH))
-
-c-gettimeofday-$(CONFIG_GENERIC_GETTIMEOFDAY) := $(addprefix $(GENERIC_VDSO_DIR), gettimeofday.c)
-c-getrandom-$(CONFIG_VDSO_GETRANDOM) := $(addprefix $(GENERIC_VDSO_DIR), getrandom.c)
-
 # This cmd checks that the vdso library does not contain dynamic relocations.
 # It has to be called after the linking of the vdso library and requires it
 # as a parameter.

-- 
2.56.1

