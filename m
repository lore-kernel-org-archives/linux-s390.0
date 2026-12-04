Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363451;
	b=CkQdmHSRC8XBiGLShC3U+LH7QnnWweWAmHB21qnmHMmIhfLX/Kkqern1xa86XzdwHTbY
	 S3FxKGuAXCb9AxMNl/dAdJ3nfqSsC1TMOwjLGMwrNEBvXob8j7E6OnTWZVkxz9qGnKON0
	 pJ+YyJZnmXWHuUXG1x3ey6Yq8YXCJahqxHiSiGA/a7pJVaWUj6PRkw2QUH8pk36ZDjH3O
	 yCauk99iyembo+46CQAiSzZBl9vWQkAdSmQ9TXLwqsz9HPThbEa/PuPDUp2HjUjmC6lkt
	 BB0u784GzoPvZsHST1q8MfPnq09x1Zgo9sAdaUPTyiSs+ikX/Ruef9wTOLDeFxv3vIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A1t+rnKPTlmz4AwALGVKnhQi//fO/K786W4re7g/fyE=;
	b=i2MkVa4QMMpnlw0cN+PwJIuH+Ut65sHUIOITLaCcBNKwWU4pKHeRNLVeMsFqTmu2Ha4b
	 42R03SuBqlY9YW7jZfSLaX1B4ZzwT5WbY6lbi94BY5gWQHVrwZxOMqT0sszrglX5FR/2C
	 oVWTPyp8D3nBeANdMkM+7X+wN5v5KfgznahaP0xMntK48ZmRmHytCWQjjLNtVa7A0liIP
	 DJGTLucn9rT/mO/glI7t+OEiTYUB3dc9zSHbJ+kyvKCy6qVCCXpfSY3Hzv+wdyCCLVMUg
	 9w4qYUhrLqhNeGNe/4kxb6EOYcycSkt7TpK9JKvwC3FWOa8Nbns+/HeGt5Ej3YLfcDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+sEZGhE;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DD4606A68D
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 05:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07DD4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+sEZGhE
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-377157fde7bso239659eec.0
        for <linux-s390@vger.kernel.org>; Thu, 03 Dec 2026 21:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363450; x=1796968250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1t+rnKPTlmz4AwALGVKnhQi//fO/K786W4re7g/fyE=;
        b=a+sEZGhEuwfgkv39sAKwrjIP5KcccCdMUODevih8BX/dVSR44fzNKPx9g+0vu8SRSH
         awjIkxHjTNSc+99JaUoEEqQFeT82y3RYSUZaof/hOWTs0J9FcpHxkpN8nYmceSwe8k4Y
         DZ+eGdlGR1S0C9k1Cu9atyGUqlhi++6HiZ9CEx5KpTCT3ptFhOBKGjhWOs+vtDJ0V8Mq
         yj6+mBhcyexdMPOjY8mVr+PBUHhRX/WitTYlwYDU4f9xERDYDufbXV7wei7mDpKmnr3J
         xRc+Kbb2V7FhZMRlpq3P9Hz4wp2qL5fjdJk75FO5nh8SbNFRevKfMk3lqiby5vP/OR0y
         R/cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363450; x=1796968250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1t+rnKPTlmz4AwALGVKnhQi//fO/K786W4re7g/fyE=;
        b=KYciTXZklDjXigtBdBC0SWn1eTWgnex/Ioa7eau4NErUlgGGtovBVuluImuNBeYzIh
         S5liYgGeOjmnuyTQCjBgNbGWgmAXvt4dujOdW6YTKEqNj9OL6N4toyiCn5nsnbmmsKFF
         JC9TwVzqxdlEbmESblLwXsGITiTJGsceXZjVd+2wNbua1rcqVl11Tv/AygX8sS6BPG8i
         qWdWhBYABgHUeTgqPFVejLOIOPVULuhRxyjwwFppFVuDy4dqE5U3v2lPlg5XmIkcq/xu
         pAoxfaS90HDeIPCdYSRiYi9DWTYJ0YnIPYS3eThkG0QN+GUNcc4M44cxmjNIugAg4eBu
         64jQ==
X-Forwarded-Encrypted: i=1; AL+hErG1gTXIZXPAkZQ0H4Ln+dIbwrEC+nAbtYb7O+JBqxy8VIjuLgx/M53o7n2hR6QOAYh6ox8Ad3BOgqKG@vger.kernel.org
X-Gm-Message-State: APuU4Z88Tqd3wOEROD4W7IYjxjO0IWXxMIdBcBaFdqr2mUFoAPgPrqSB
	DBwan8W2WssgtpUZEuuYtuncG04eR7AW5hKIuHoEUWN+emSVMJgGLiOh
X-Gm-Gg: AZFdTZcTuz32WlfO1KFLmFqziit3DekBOOZ713vbJmr+nmezy72xNzWCImvw10yKhGR
	aNKE6Tbq2ZOJPAvckdSRjK3szvRkDibGwizl0SqpACAlxrTrys0nIdO5Q36hpF/AHna7hKn+x4Y
	x4s1rIB8lVoLqEGijgMTf+gDaVs4aLFek2BULKaWYcUvtPWVW94bcg711JlVlOxnXQzks2xJc4k
	xfTuhozP3M8yahlWUy/YhTL//kx3IZ3uULg48udC0/u2ATNLXwhfte5GN+lfqhgghaHXbdZUqbv
	2LXYBjbWVha3Y15uxtnWQpsJUKONp8UF1w07wd8VztsY/kMHXMabC95WOyE6+xqP1ao8kN41c3V
	c5WYBLSSnE87pj0f5WHMp72Ul6ykRO2kfW3i9i9TWJOeCuoxSR03FMGw2AgisYV3Xeb5KKLKjsI
	QZ13fM6ZsGb2QHF2JaG8QnT+7eYaw/R5TYZXC3gTbyk+T312yyx9eakDY7g711pVeLFLHTjB/pz
	Lx25QULWMJGr5BWsAmf4Lnz8Ov+W5aFEb3JeIWzcYthxsE9rLkSgRujdnB5X7+FLbrR3VGf/vKR
	KPyV5Vr+tWpuhUriUIvQZIMDY3j8ts9mvllgtzYwbaLIVJV5lkCJe8im
X-Received: by 2002:a05:7300:339c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3875201916dmr1213837eec.4.1796363450108;
        Thu, 03 Dec 2026 21:50:50 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm3745822eec.20.2026.12.03.21.50.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:49 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	syzbot+621fd56ba002faba6392@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH net] net/smc: close non-accepted sockets without holding the listen lock
Date: Fri,  4 Dec 2026 05:50:38 +0000
Message-ID: <20261204055039.1895267-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1bf819d9-fb9f-4f6c-adf2-4b289982fea6@linux.ibm.com>
References: <20261202175908.4136866-1-zhangjiayi1014@gmail.com> <1bf819d9-fb9f-4f6c-adf2-4b289982fea6@linux.ibm.com>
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

Hi Mahanta,

Thanks for the review.

On Thu, Dec 03, 2026, Mahanta Jambigi wrote:
> 1. Say why shutdown() cannot race. [...]
> 2. Spell out the queue locking while it is walked unlocked. [...]

Agreed on both. I checked them against the code: smc_shutdown()
returns -ENOTCONN before smc_close_active() for SMC_LISTEN, and the
only callers of smc_close_non_accepted() pass sockets created for
incoming connections. smc_accept_dequeue() also walks accept_q without
accept_q_lock, so the "nothing is added" part depends on the state
check that 185a4caeecab put under the listen lock. v2 adds both points
and the backport dependency to the changelog; the code stays the same.

> One minor thing, not for this patch: after this change the
> lock_sock_nested(sk, SINGLE_DEPTH_NESTING) in smc_release() no longer
> describes a child-lock nesting for listeners.

Right, I will leave that for a separate cleanup.

Thanks,
Jiayi
