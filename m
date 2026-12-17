Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486776;
	b=fPCRN0eCIf+AgEh0DsvwEu/j8UQ5vVXlESc5qykZYVFs0fM2Q+LeFMsKN5Rc+Uq+le2q
	 1AmxSrXhq4Vk4OHbDd96WKbu2ulGMMq6+UbvKXWuupdLDbJBbeQFDQnvHF62M+hIGMH4A
	 UPxCFt6dxDW26sNVyFInFjj22XJwpvzyYsc5zPNPi2bUWgNYHDeCT9Q/JD8tt4PEgAsYz
	 ra7cP5Mq0CTj9LhJFHPrcwWH1s0B6W0Y4Zb+7HEIJ3dWdP8e7oSrMoq8mevXhVbfbUVqw
	 KQh0K6kZNyQOPNRUrlApYZR8Cx3c/C6DZPSeRzhV1hdufvaQZSxx5JQF6QpN8XLy5RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
	b=z/nY16pnlgS52oswq4obUhBNVT0jkWGruvhh+PRXRI21bDV3i4M3CGYgMo+Qdmhtw6+a
	 L0DX12ymA+Gb6pTCfDMiJGV6XHDyCiSAjb2fP8/Y7H902l1Nm940HHOfsW/FDBK5yp41C
	 0/b9Q3Wxh7WzF1MlGj1mJ43tBLQdpB/U1Za11S0hKsDVOqa3ovh+jDBVvlaFqM0yJ2ZcM
	 tcKCLE+sxW57Ax4ag6u6rH7bCuaHo0IwdXQzbRlpJPma4XIH1z1Y0nmDmQYnFuLUbnZJB
	 8k24Oe1OM6EBG1NfSQPhvEWpnGnrP7r+ggY3uxJBovQUXXBoZpJW7rLdon59t7OYweQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UiCgjgBe;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FE1606A326
	for <linux-s390@vger.kernel.org>; Thu, 17 Dec 2026 05:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FE1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UiCgjgBe
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5804343488cso991731b6e.1
        for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 21:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797486774; x=1798091574; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
        b=UiCgjgBeC+5FgIkgXDfZZFVRjMUcQL/SbYu7EIrQQfG3xGCOyAj4QjcFsawyaibJIg
         n3Xm8nBT9xyL+4cY0uS/uBBUyfru2fVE4IstkajZUIThrfcrYd7Ef+RybszqZyeKPQ9T
         BsFAW5Z8gsvqr0Vi+OXKVK0Kf6eeodnRbKpQ+h6k8QvqcG8c4/F0P/K4n0sffdpn+7os
         nL3xRVk+dzyyunFUIW0ckAjlp8/LXtnyVPthXZkGlpxwau9vfS5Wd9/f8q3KXiIRaBSO
         T0JvLiy4CMBaOPKQprmmk6TrKmN2L2Qtumj7wQqe6TsZ9pqXLcsQ1kg+msQjW1WrVhiU
         ZrEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486774; x=1798091574;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tStfNkfb5ER9f1Ym/fggGCd8xba8UxsyQAHjTsgC90=;
        b=xBMQjndtBpi5EcuCCYgcQImtSZK3+ApsxraqQOdjXB6fBKWHOz2+qP3TtADxy75hzA
         8XHNiNnauMcTguk4M/kppnPwDu/SXFqY2aPrJQW1YWiWU8IFmQs9xJvKBK8bOEf/TmCI
         0h/NqOvlfJuJMqsw/WBR02zHxHnG4ZeNuBUGU8nrp2cr/LZd4DYrSs7FSJsjOwnIfjb5
         1Fi2TALZraMtsx3HlzUwfqI550MmO0+KyLG85b1BtN1O2v6xdMzPv/4bQRsTJghZxM/U
         1FreQi/4GceVsY9mUbmy4+L+kgZddHZye/CapDHwULuVuSieTu2VfxNG29NqsvjwTuIm
         S2Jw==
X-Forwarded-Encrypted: i=1; AL+hErE1keWZHEO9Gs1Nmc20FC24pHzW+pBB9/umzhICMggW4CnJvXiK+j8ZSnPWKDS4dXauUYOrjW5XOF1G@vger.kernel.org
X-Gm-Message-State: AB4q+uGF+61gCb8ymQKRwxglsTmdEFo+y9DA9FZDJkZpZ/IREecd5JkV
	Xbwa0eyCIVTb13JFbq2j/JOWLxZNkouhGt24T6sjrhwYYZwFKGCqwDblpoDUV/DlafYAHFPZvHr
	vnboQNVQH9Q==
X-Received: from jabf4-n1.prod.google.com ([2002:a05:6638:e104:10b0:624:3efa:b1f9])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f07:b0:550:6056:aa66
 with SMTP id 5614622812f47-58253699fa4mr1411497b6e.16.1797486774230; Wed, 16
 Dec 2026 21:52:54 -0800 (PST)
Date: Wed, 16 Dec 2026 21:52:19 -0800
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
Message-ID: <20261217055226.1748829-5-irogers@google.com>
Subject: [RFC PATCH v3 04/11] tools include: Add linux/uaccess.h stub for
 userspace tools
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

Add a minimal tools/include/linux/uaccess.h providing a no-op
might_fault() stub so userspace tools under tools/ can compile shared
kernel code that includes <linux/uaccess.h>.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/include/linux/uaccess.h | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 tools/include/linux/uaccess.h

diff --git a/tools/include/linux/uaccess.h b/tools/include/linux/uaccess.h
new file mode 100644
index 000000000000..5a9e6bf4cfb5
--- /dev/null
+++ b/tools/include/linux/uaccess.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR MIT */
+#ifndef _TOOLS_INCLUDE_LINUX_UACCESS_H
+#define _TOOLS_INCLUDE_LINUX_UACCESS_H
+
+#ifndef might_fault
+#define might_fault() do { } while (0)
+#endif
+
+#endif /* _TOOLS_INCLUDE_LINUX_UACCESS_H */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

