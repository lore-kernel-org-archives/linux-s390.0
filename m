Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954119;
	b=5JXzlps+HXuanAYWyvolPD9qtB5Kb8a0Riie3tUoyzARFWdYLhUiHe6o9BzsdfJupPZP
	 qioSxdTZjMr24hwrh30UYbWuxJczKkAHIgZuN8oZydXigjugx7poOEg9gBIxp61aSH8da
	 ZktUz6APwcQO+4BfxpRd7CjHn3ro56T2y4KNGz01kr0uvCmIPTGPzha5wYuTqynbnjk4L
	 yXcXYiySqbsNhUU0ZNRoDBhWUSGpyVn7aLwxup1sHq0eHjQN/COHsyiOEl2BNQnSKjktI
	 keU0oPlVLAEthQIuJy3nhy+jsEZ29YWkhqVaLxnZoIcDnOZkSWB9AUjxBG6G+09nVAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
	b=pbnMQ0ric2HuKVTGDrUNEpYCE4IPm9nHG5lefZrkHjoGPWKmtl+jxu5gwlt3Sq4jjo/5
	 Ra+5C1AD1+mXh0Jphh/6ZVGdg3MWXXhAfnZUJPZzhrbW02keDfSd5xE2rePy/nPVWJnai
	 IAMEg2RD6+In4dw5Yz9BHTUXrbFxlRDixrdbLl7DEhln3VnMHwLIXvGFn/08iM5pmXtn2
	 MSYA+eJZgTqlD967//NSGL/mCxW8if/lRTnpEQXweKAu6K1zeG6qMLrZez4WIbN97wpPA
	 NfopwbP5ZAeO/c2rViMVz6ooDSwGMJT6pTBJ7v9+NTxf7vjL9aoUOWv/TFBrr+pPQjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+zxHVIb;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DD5606A327
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 01:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DD5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+zxHVIb
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f3c616c84so13533385a.1
        for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 17:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954118; x=1797558918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
        b=J+zxHVIbujXZBIeXU8NyDcMeq56upOUDon/Udk8PJ750msg9ueARwgC9LJ2KkFrwOY
         Rw9RfioMCAtYp1vsJn2XBkdAqNCdgOn+0Mv+qBAuapwi5ItBqr50mu5JPzOAeLG0MvCX
         mNLma3AKeHqAl6YhxW6svO81hEfm+aUz4IQZIjeqinH56GW7OzlnIbP93vGJ02/1VoEx
         7y58mapkJQ/YIHyfGDfVmIliSIcVDmDgbx/jvdYkxFjmIY7NGIlWw9cobm3Khz0dRHpF
         Eb34DIP7mq2BZyQYpTb7LeXpxr/6cXfLF52m7e8NCVgwh0zv4OpTWpvyMyRrfT5kc3Tp
         x+wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954118; x=1797558918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
        b=Q92tJb0gJKHtzkqRaqVXpsYzjUfp6uVtRMSqPv+7tP9DVlA8LEnHixiKEt6j+aI46D
         M7Y2cyJ0Y7XXR9nTO+cz5W4dR3WO1OAB8VTO2uGYu4eVdnA+/Tz+obltLoGUWEk9CqXb
         TMEnTi5o01Eqxtk9Qk9F5WyR1898Pw7DTBwUZstKO/NCvKq+aATBiohY6PEAYWK3nlSO
         MwKywoWNcQwVKPKCICQ1pngQn+3GdrkIjAld8muVv6Qf2OILDUDDbLX+xD3JwdwTqeze
         yDH36GDl/CfpjajU9gZHtTXOphYVmSTgLTwLOyn/qsXcBuHo459gav2sGKopTXlZDbra
         61Qw==
X-Forwarded-Encrypted: i=1; AL+hErGY4W6cvoJCb6ltzKwgvaPx/BslbUmTfmFUA41MJMWbjHYOJV+LtmnnVtg1/uKBdPr3Y6vyOIsqQisF@vger.kernel.org
X-Gm-Message-State: APuU4Z9Vwr6m+g19B7v+gS6xWugOOzM7lYypBhoiRYMO7yNl5eIzO13N
	8KZW+MLW8EZqr5aKSLFdo+G+V36loG3/eNdrHUz5i9Oqz8wtRQiI90in
X-Gm-Gg: AZFdTZfRynsdmfWMx0Pb8Nn4gJ6mfocZms0qDg5MFwRYqbbvI9QUPYOuC9KpoqkB70u
	m1mCteHBz5wOaYjTm6k8sOumXd5eUk64FyQLrAiG7jk6Js4quZR6CkLQhUdT7lChX8SY8NzwfWP
	jLXznvLncXWUnIw3F3NzHMP+9yvll5sd41axqXKmQ+l5X14vQVY4nlNOkrl+oNIMDWIZfZ6zYn0
	HXQJbpc9T0VKw9txnKg8RNy5nG8rMrITxZlsRZNBffD2UouR/MZXX+J3UADE08LcoSIfcPUNFNx
	FXPbjVxzHzR8C4zColPfc8hxs2JD49vLuhbXI9Mv/v19AZ7hiVpQPHQpi5L9XjMm/EM3pXkruO4
	43+xWydRyyKDpCaFuqlLcNSaFaMiMo5/eh3AINZKCYl5NMal+FTX0rTebQpbfOIBQG0sM0iebMI
	hyMgY7kem7/F65o0FnEGRcgSlnYzOT+WShvpyAX3RUvrsOHAYWbDRK/JfV1k/w4D5/7PAhuFCu+
	/Hwp0tkwh/6YCD4mwlWy4ff9tlVTHxY96EdNRSxlR/ejbM1LFyhLh+66/h+2xppwGPlEwPp9vCd
	cZTWFtNBY4ofdUpV+utMgkV9I4dfAwEi/nC/NcGmHnwCgYYcwHAeI/yJuaS3hRC+1fgQ14rH5Pd
	rVAblMmqMsi0oKUCq3jY8LXa7I6qyQPHyvt/oQXuHzALjxO8kNTW9s4w=
X-Received: by 2002:a05:620a:1720:b0:944:6d8:9c52 with SMTP id af79cd13be357-94ae6db111emr159348585a.57.1796954118545;
        Thu, 10 Dec 2026 17:55:18 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:18 -0800 (PST)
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
Subject: [PATCH v3 1/2] llist: add __llist_add_local()
Date: Thu, 10 Dec 2026 17:55:01 -0800
Message-Id: <20261211015502.55084-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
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

Add __llist_add_local(), which sets the next pointer of the new entry
and only then makes the head point to it, with WRITE_ONCE() and a
barrier() in between.  This orders the two stores for code that
interrupts the writer on the same CPU.  It is not a memory barrier and
does nothing for readers on other CPUs.

rethook_hook() will use it for current->rethooks, which the stack
unwinders walk from interrupt and NMI context.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 include/linux/llist.h | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..705c7dc7c14a 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,28 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+/**
+ * __llist_add_local - add a new entry to a list that same-CPU interrupts walk
+ * @new:	new entry to be added
+ * @head:	the head for your lock-less list
+ *
+ * Like __llist_add(), but @new->next is set before @head points to @new, so
+ * an interrupt or NMI handler on the same CPU can walk the list if it reads
+ * the pointers with READ_ONCE().  Not safe for readers on other CPUs.
+ *
+ * Return: true if the list was empty prior to adding this entry.
+ */
+static inline bool __llist_add_local(struct llist_node *new,
+				     struct llist_head *head)
+{
+	struct llist_node *first = head->first;
+
+	WRITE_ONCE(new->next, first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+	return !first;
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
-- 
2.39.3 (Apple Git-146)

