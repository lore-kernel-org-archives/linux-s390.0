Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677575;
	b=Wfdjo5eULm8AOO3nTzjse63Y/OuaVxg/ewoHqWJCED5p88+HPGHenGca4OiEr+syibdo
	 QB4xuXF3SQlBIVEzFmKG0tJimrTbkCWpb6F/4uVzxMAYreHYLAoXiAQSf+vjTWKjwrXQ7
	 hkX7vAFR7j2JRb9LkY8sUhgDhFD/ovN0AM4eho/kuaVm3NPQOeWV2kY+lLny/pVh4ndT4
	 e5hCwL8z3iHXX/a+CILVLUncCmhYYXvSfmXmTHzts3owhWhTA8Y18tOxZ70cIBzSA8rnY
	 MoG3ssco6l1VMQQYVDnvIpcDEw6ICKnvJUn6rARQVifU4n1vUDPCu5wTQRfe5R6zUtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
	b=ZpUuKN1/l3/COcguYbrD5u9f4+yoQhfS/Km1O0jYIKc1txfhrAit6DVjAFkdWIT9HqM5
	 Ddl4y/gsQAF6BztT4BSpdWSol4YNljtnpPHf7sAgUqXu2u+kT8F0iObKXqfpVjvYcjXI9
	 4ZSc56kzIxYDYv33/eQD60O9ozI9QQCJXaLCECjNARtvPzZby6VpG0Rw7uIgVW2x1Qp8O
	 2asnfZoiZe2ycn8KIm3i3rSP7D5WF0QJSdfLfOocRkKuP1gZfh3TS1cg4rm6bNtEn7l47
	 gWOewqmqDzxiMxv0N1aRDNQ8Izzpt2tfXI5egUhwwRzuHkX+eV2fxvZQ6Dtm4n0JMIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EjUd6c4K;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982D7606A336
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 21:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 982D7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EjUd6c4K
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55b8cd4e2abso37314041cf.1
        for <linux-s390@vger.kernel.org>; Mon, 07 Dec 2026 13:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677573; x=1797282373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
        b=EjUd6c4K5w/1C6nW1Js6DZslhgyCC+JNv6R3zszbYLzOAKfQDP5332FvsqWCOm7ppD
         bLHYSb3a2cwy9kXK84B8OeRblF1ffRhCS0/6jd29UL3vqR3Soi+h5agpL8mjaqyccq4a
         G8AswH3CDrajH6CF7jUjB8T5phXk0FipOlxyymf1RN69Mn+ykfUuYUxx81KS09MwirNg
         RKYRlclPmaeSxGAtUo54EB+No6ZwCbmgbNFDUylLkYtZPlcDirWwaiagvuJbdTMxykM2
         hOj2dvBkvH8jYOOs2kXhXzLWalvljUztwzIvvG8oxYP/+XtbnKg1sAZYIFlwlkKCTtjw
         Xbfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677573; x=1797282373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWEnN7t/qpf5LrwwKlGgvFYk9/eCzGzMJwGNAXU6Ei8=;
        b=SyEF38TSzK/5tEAHRECO8YmpbHOm6wqE4CxhvtC/68a9zmAw9hKBbKgGCMWZ5Ku/pi
         KGf+1JaJvkpmPTBHntNDxWoDq2mIqB3vgvjPMjaD4lSsLs/xZuPkQ+6G40/KSGvLZsgj
         5K/NOMbh6rGoOUgy1bkSqzVqajD4VLWdxEBRjWb1BXE9RmfDuWIWbJNf7XcAs8kssR9G
         iwajonOzZ2iICGzTvPLFKHMxTEFrJCZq49IGIblHNv1O7s1OlSm4CimU8TJWNMvvwQmR
         z5aFll4zmWrwglp/n2CObsEYUYuZozfypq2suLKr1fiDY+08DxoJBx8C6aNUxh2gXgWU
         0vHQ==
X-Forwarded-Encrypted: i=1; AL+hErGvk19BZI4nz8NLUw0ZqUORGxZj4fR0ecUHGNLXDZlB5THny3qQECxBz5jmLCFa25ObXrLj2pr7P79U@vger.kernel.org
X-Gm-Message-State: APuU4Z9NrISAVDQfgWYB3n6ksqZSATfyvl1XhQ0u2qqxxiSaVFQ9yD1h
	fi3jJcjIPzysgag+LBZArtyjMt5Qq/V1ro7+pZ2cAXY+8eWpBdCueBUO
X-Gm-Gg: AZFdTZf5S7NXSgJDgH8vzvLktC/61Jg4dh7xI34S2BhG+5tb82Wjq01UkAXaNdYw0VD
	we3wkD4eeZobTjH11ytIJ0JmrrKLqa9jdVJh3jbQb1lm4SK2k1XnVITlAkgmuaFDKSGBWPXViuV
	sDpJVQyQ9Au9zEGYWq8pprkR3PuXX2xPAPhNYKJcYv1Y85RpBpfMiMwe9UzRZGFcf0xADCzqc5Y
	6WG6IWx7UvohTYM5hgfsQg9KYYTBVpOJM++yG26UmP1WZMyxUO55Yn1/5/xNa5cQ6fFePUPXNSN
	whSRXxyPNRlh0oFbvUYpCvmSOgLowkqOH1ZUDIwX3hgAUF0vwInSpK58MBNuBRMBPfDTrf/i9yN
	k3on+SwF4AybhIhNHQi8EWDqnkb3DEUauyVCDYigQaaKF2Ool4Nn7Hyi5y1nE9iO63E4YEKO6s5
	DJAPCTWOD1ZseS2fF8fxJw1X/x9brcqOUBupZrfFbQBEteU0pUnDQ/PBifzywp+cld3Jbrgtvne
	FhDu2mtKpcBB42APUjtTTjq5d1k3P6mjcZgTi91PU92C1iqNsaVbD2bbKnnfpoSX1exTi37CY3T
	Q1patVuDEWAcwVYaB+V0x2x533D9GTACEQtNYFjT324XyFyrbsUbKjQs6tkyWJpw1kzvJ2eZWtV
	lmierMAs2JbFt165z9Vx63B6ZplC4lUWOXkznzJaMxNoVYA1VdTNWb3Mdfg7p
X-Received: by 2002:a05:622a:58cf:b0:55e:30df:da8d with SMTP id d75a77b69052e-55e38d623e8mr163583701cf.35.1796677573430;
        Mon, 07 Dec 2026 13:06:13 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.06.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:06:13 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2 3/3] rethook: link the node before replacing the return address
Date: Mon,  7 Dec 2026 13:05:34 -0800
Message-Id: <20261207210534.47295-3-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

rethook_hook() replaces the return address of the probed function with
arch_rethook_trampoline, and only then adds the node to
current->rethooks.

A stack unwinder that runs in between, from an interrupt or an NMI,
finds the trampoline address on the stack but no node for it.
rethook_find_ret_addr() returns 0 and the stack trace ends at the
probed function.

Fill the node in, add it to the list with __llist_add_ordered(), and
only then replace the return address.  An unwinder asks for the node
only when it finds the trampoline address, and by then the node is on
the list.

Fixes: 54ecbe6f1ed5 ("rethook: Add a generic return hook")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 kernel/trace/rethook.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/rethook.c b/kernel/trace/rethook.c
index 0ccb4b7c76d7..99649c9b4b3b 100644
--- a/kernel/trace/rethook.c
+++ b/kernel/trace/rethook.c
@@ -197,8 +197,8 @@ NOKPROBE_SYMBOL(rethook_try_get);
 void rethook_hook(struct rethook_node *node, struct pt_regs *regs, bool mcount)
 {
 	arch_rethook_prepare(node, regs, mcount);
+	__llist_add_ordered(&node->llist, &current->rethooks);
 	arch_rethook_set_return(regs, mcount);
-	__llist_add(&node->llist, &current->rethooks);
 }
 NOKPROBE_SYMBOL(rethook_hook);
 
-- 
2.39.3 (Apple Git-146)

