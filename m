Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677543;
	b=lkZP4+IkIti7H9hb/ejrEBnD/Gv38JAs8bO17HXBjZ5JJe2HCW7Qg4MqvH1TQGvp1brS
	 AXj9+9diNRMdhsSyD59ZZx8mTaYerkQGHeBM9jRTFMN0aHicvOCaJ1n+8aclZqCBOQgaG
	 R7vH6zD7rgk5QxTkVs1Lw4oOWwXkndYI0dE4H1trkAyEJQH7V2DjwRg/7tRgAlB1X4n/u
	 ZXGPUXnAv5If9zjkFXXNhmOEL+RAObcIvetV8YQMzCEjhWV2iNIgTLx1uh/lX3QxOjkdu
	 mBkCmMy+w9fUcOXxwbI4U3kHezvZdHMXX+vzveDknq9ipY6ElsOfFr1zdhOTruFJoJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
	b=ZoC6OmVFbWtAVY7tYtHXvp9BsHnFMHOQAadYtlzYdWCEriUf1UWj6PpCLD1dGH4jqIXE
	 QdZY90eVBpJe3xV0uxhsrsV0R1ZVJONM5cp7rXa4MpBYb/5ktYCT3P5ezp23M+Ke01CoW
	 9pzGzrmyjnikri4iHrEZter3mOtMLXiqzQRXGdQOtIeESRh8XRvidpR18oKhf7/d435PS
	 uU3N6YT3b0n6RMlNbaUqfrk+A51pwkOpvZ7U8FsjUaIR3VhX4R7qLagV84PMxFWBdawY1
	 XVV9QPbW3WtCpxcsPdy4USIkxzs7Gi4cH/fn523u/RjOi4hEl/A7C/ZAVXIr6HDhfug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fz2k13/f";
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4553E606A31D
	for <linux-s390@vger.kernel.org>; Mon,  7 Dec 2026 21:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4553E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz2k13/f
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921ddd1c983so43243246d6.2
        for <linux-s390@vger.kernel.org>; Mon, 07 Dec 2026 13:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677541; x=1797282341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
        b=fz2k13/fAKqwWX76CQFailStPiSunT446pRCdD9MLSDKsH6Fbrm7XOqvU89YdS6D4E
         aYGmZpr46P6QEIRXKLk1MG1MW3aFkWAXi1TGoNoZ5rGIjFP3e1Yme+XxBxtpXzk+pQXo
         ziOE/M+poKBq403+haG7JP+LsEsJ+s9LTkJ5aIZwN92RYF+Xb+OW0RSE5TqV6CJmN7Jl
         ryUfb8Y/I+KPaEQITFhl0ysof5tnYnXm+DKqtcBCxZ7xemaTZ5rkZHqFAAm1no4wB+ja
         l1gEu6Ym7ts7x+Z0zWSZ7NCG4coh3LB+xwQPeeNKnjMlErLuCJQNmd/SVDV3CxLu76lW
         OXgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677541; x=1797282341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
        b=FsE85VQ5Si1dNCHADX+Jsq2H6ig4JIsLIuYT7dV8dpXpbKvc/F00Soz95dq/ddOQXA
         k4qutcXhjormueyZ7+ouPXWP720gqKftTzXr+xU4eeuVhDKkRWnv3h8nonUBghfbCfQk
         0/285dJ7/YPcb+c8KexWWT4hnwT77Rf6ye1H3ho975LMNAk/ajeP3IxhFCnISGxbeFQT
         3jbyTZM2phH8Cu7rO716cuV/BtwhR+X2SXoGqTJiRfb4sZhaMpUpi6c4AYghtteFHwGg
         3acw706+pZc9YFzD4TygE00EAQV676Nhtas11T02wX42ujwz4Ic6HQonEmp7cTe1XiJV
         zNAA==
X-Forwarded-Encrypted: i=1; AL+hErG3lOhLj3SiSG9bTMQW7CGcjXEdhO6mGuuIFgm8tKfXKucflxI+wpB6Jw2Ratyz4Y5rMRg0QFWzlEoa@vger.kernel.org
X-Gm-Message-State: AB4q+uEutPN8dkOAvkV5qempGbfPlcNFzQ7Ci84oct9HSEVLOvwNOREk
	bHOunjHA3XZLdxB5vy/QKPUGBb+JiLUUOy4OCgEL5OwFpW856jiXx5kN
X-Gm-Gg: AZFdTZdrZuFy3TfmFliN0ETJgG/Y4xzsXMEdGIqx9104zJTLuRqe8mApJoB8Y6Ps/9F
	1MoT34woxZK7bMnllFek4GSmo6DAAxzyp4yzdKApjLyVrsqcSopYgqCCO/HgoiMnbJvd3IDH3u9
	KYxgyA1igcfET1sXJiykEVLQ4ouHIS+ksI2IirdBIhCKwRQaNNSLCMUmtchQ01SGu9Spc1XQx7i
	hofzK+z4XaOn65VSJISo7rOhX5ASpS5m0+NVdMC6rVDRk1rqK/8jNSAnOsKf033xzrsLEOKTBHv
	SVf49u+U9FMghAba/EnElTpCTcqDZN0vb8HwPNQGzkCBF+nM8kwpPIe0sRI3Er60SwfUFK1lwC8
	tmjVS//waSzYdlzcr/e8PsAiGXPGkF9Grfo6pOKQ9jc7x3FwHKY3gqECd0dHqDdQrryVszBBXw0
	Y0A9zOaX1fiR5xA2ZB01C8ikha6y8QNAC0u/OFPWs1DNfomHG2I2xD1Q0KqAlehRW3TRrkXZnMe
	tMM6iXKdXAK8BTZqYUoQ4TL0/sclVdtHYqGIsWdaVxNefXOvFiUGg7enS/DzTKcxOZxD1OaGl2e
	6VKG9RYME8NNw8Im7IxuBIZWWP2T4xoc3wW26rAzZzOvoF6OKJY5trtA9AcspS1rp5InFD4+edu
	XtLFTzwk8WGW8vgQG3Jdm5sm424/5WYxiOVTgmA==
X-Received: by 2002:a0c:f08d:0:b0:921:efac:ba70 with SMTP id 6a1803df08f44-921efacd8a7mr122434796d6.25.1796677541047;
        Mon, 07 Dec 2026 13:05:41 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.05.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:05:40 -0800 (PST)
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
Subject: [PATCH v2 1/3] llist: add __llist_add_ordered()
Date: Mon,  7 Dec 2026 13:05:32 -0800
Message-Id: <20261207210534.47295-1-evanfengff@gmail.com>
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

__llist_add() adds an entry with two plain stores, which the compiler
may reorder.  That is fine as long as nothing else looks at the list
meanwhile, but not when an interrupt or NMI handler on the same CPU
walks it: the handler could reach the new entry before its next pointer
is set.

Add __llist_add_ordered(), which sets the next pointer of the new entry
and only then makes the head point to it, with WRITE_ONCE() and a
barrier() in between.

rethook_hook() will use it for current->rethooks, which the stack
unwinders walk from interrupt and NMI context.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 include/linux/llist.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..129f38ee6acf 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,14 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+static inline void __llist_add_ordered(struct llist_node *new,
+				       struct llist_head *head)
+{
+	WRITE_ONCE(new->next, head->first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
-- 
2.39.3 (Apple Git-146)

