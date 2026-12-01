Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160718;
	b=PySx8DCSuDTgfJpI8m/hud29rSM8Mgq+rDN20s1T+L3crSi0pC9UjOv2mEBl+/lwmrGa
	 fj33QN+jaOd9ubgeVxmrZNPFOUanykCYIv8GW5cZZnamUk4iKv4aLXvQm4AiBD02sS6Z5
	 LbE9dwDH1cWLQhyJ+ReQbYPgJUqRu4Jg5pYSG+RmQm3m1QdB/ZmZAiqv+Un425qVXJ2WH
	 6aAoynGtuFueJPTAEY6GCUtRXWfzK7Pqgeb80Y8IuaSgzyY6xg0U5cSdepPzX1qu2z8Gi
	 gnMfzz8qK15557d1xjoFQq+FLDiTEpudZL2gHkWnELEFc5KWSKIn0/85oKq330FXZhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tkmnPI0kSLp4OZM3KPv4kQXNF3c5EOATjedZgW5wH3w=;
	b=QmFc6r54WYzjfBvPAEQ+FbwscN2A7shl+g1rqmqAFz+W4gaXWB/auagtERaq/bxCFSxM
	 1IXsphNfL3VB+aLBgCvzQwsEQBM5dBlfyrtSJVyLyyZDSxQBvjVbwr8OxQalqd3TvwiGi
	 WMuanfN77XNfJWVgy3tEPK8HrnHHQaLC5C7yE5guXQRtMlmBFur3ElqOMbVN4K0eCwpfY
	 uFccDK6vn9K4sB55pJPoGi6+ZFGgVz9bvDVqNGUs6ueJv9PBUeBLUY25gXK+lcZ+htmza
	 FWETgUyS58cOmwvMXW8uqKS6LB5oIJoSfZZIEOsEP5O43iUwSP9+lFjNrQ6cTQ/KYow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IyB2k9Jt;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB3E606A333
	for <linux-s390@vger.kernel.org>; Tue,  1 Dec 2026 21:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB3E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IyB2k9Jt
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94961b68685so988384985a.3
        for <linux-s390@vger.kernel.org>; Tue, 01 Dec 2026 13:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796160717; x=1796765517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tkmnPI0kSLp4OZM3KPv4kQXNF3c5EOATjedZgW5wH3w=;
        b=IyB2k9Jt9lkjMCHFWhL7sQqeNxbV68Dzv5ETRmmg29EHFsRggo2dEmorl+mcza4jsf
         qXZdwg1EHeGYhiiARgUX5JLs7K6NtKHcQhXos4bAz+pXLz4bHVPp+UgKUHYpm3lqemuh
         PpMI2DT2fJQtCakQR/bgazyK2LIJAOJBhkXNu3tkkiilcLTST15l5wF87KXKhK6blXls
         Cgz746uaEDnmLyXTDO5rWRwe+zpYkDDTCtTuIbwB75xhT/8App9pxTog12EklDN2xFmr
         ML6JzKpZOzf6bRKib+POBuvHzqkdzUlZ94cQoYjUsnnbxAz/eVK/k2PpIz/OGpsCqVvb
         eeMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160717; x=1796765517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tkmnPI0kSLp4OZM3KPv4kQXNF3c5EOATjedZgW5wH3w=;
        b=DuU5gvgj3wzWFjfk3kACtIjsCxu4CFa1524iTWS9GeQKVH4dr/Y4s8D8A6LYQJRUYI
         c9yyc2hF/Yx5eBHJ3goIBRD+XSPBGcmsb3u2fvqXCAhntwOpgYy4Ygir0kI/6yPVm8dM
         XHzGnrtdV+kqOsWx6s6g2aNn0E3gRF7V+JpNRt0YpopSJPmMFURgNUy0jR+k3hk57OtK
         GSftlesUkzAVEBsyWc6HrXPvHWyDUNY68xnxcAhwuXWe+HnvTgnADusjuUGTMoo850x8
         VJZECgiQ/9sO77dQ1JYSf0cBAgC8cZ0hQjfhG4K1o7vs0R7pgy/+qC9GyEXvbWpJ5G4J
         GPBg==
X-Forwarded-Encrypted: i=1; AL+hErFcxJIi8iA+hoGdAJxafJYLtpnxV7LNFTzk/Qp4+VuJbewtQHfjEM1fBHpj7DmCHBF3g0DvlX07UNOO@vger.kernel.org
X-Gm-Message-State: APuU4Z/fjIHDwjT7/K0rlIwqzpwiVZqDuh304PosvRoNKkAL564OtDoF
	TsmJaSDoBKLXfU4cb7bApk8Jb1ZiQD/dO5AHk2AinXbTdeEjmx4rX9LdixPgtGydCi0=
X-Gm-Gg: AZFdTZdDA+GDkaUh/TRlIaBHX7xdRNjmWWZVKr4clVzA9QUw8osjksc+tlg305VhqhM
	DNZ/v3lqm/0IOFRHlH+RbK9tleSQUQf2pqHHL1qzbGUdvgEqYGZYMlhgWlvIKzdMU1we2cXAJhL
	U+wPX8w/1rGsf+tQ2yC60BSh88CiIbgjIMDev2QWp+7evIiY6EO+Ty45gEP/tByyf3nN+q6b3nL
	oJ6ogu6nMFut+W3IDDtzyrVzGlqGTP8MHdDZErbBM/kC2DkOMvIfcHychVi+Bn414Pbtc2LcLBz
	7CsiRo++adUvabI2jqb4oToEtKqgOEQSxKoTPCF41jOq0EHcoIl2ptJ2uVazycy+5blTTtVYcOj
	2xpB1hO6iFUBIhFMdsLaoIBePqTyiWKcefebaoHNSqCu/KEa33SzbDpM44BA7F/cDFZxq3XenMS
	r1lJ8QoqgC+Ki1zKcNnhjAIdUmnXDL0tBWqdxvvYeKqjvlF+ftcmbNr1YJbPOxLCMLH8Mf1zFq2
	SV/NsDs0isOmf//AjOFiYZw+SJOrTuJUf2vbQ2O55B6uepguyZNTU1Cp5f3sYj47RYLhHETKj0c
	Y69GO5Xvwjp/T87kEhSi8cxazcX2ov8TkCLaE1JkJ+5SnI3pKfesurfL6iT0sXj5DTF7ApbX1fp
	bUQaEBEPwMTxG6ZN2RAvgHVo=
X-Received: by 2002:a05:620a:2956:b0:93f:2d10:ea49 with SMTP id af79cd13be357-949bab2fcf2mr7041597585a.45.1796160717063;
        Tue, 01 Dec 2026 13:31:57 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:f93e:7018:6806:9e16])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3f2de5sm2901148485a.29.2026.12.01.13.31.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 13:31:56 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Mahanta Jambigi <mjambigi@linux.ibm.com>,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net/smc: cap ADD LINK v2 rkeys to the receive limit
Date: Tue,  1 Dec 2026 16:31:55 -0500
Message-ID: <20261201213155.65668-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d4a8844e-9c1c-48c9-969c-f03696ace29a@linux.ibm.com>
References: <20261128191730.30196-1-bugs@stellman-greene.com> <d4a8844e-9c1c-48c9-969c-f03696ace29a@linux.ibm.com>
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

On Tue, Dec 01, 2026 at 02:45:27PM +0530, Mahanta Jambigi wrote:
> Would dropping role == SMC_CLNT be the *better fix*?

I tried it. On mainline (fe6ff8d5d675) in arm64 QEMU with KASAN,
lockdep and SoftRoCE, I opened 260 SMC-R connections from one client to
one server, held them, and then closed them.

Without any patch, both runs closed cleanly. With role == SMC_CLNT
dropped, the client hung in close() in both runs. The stacks show a
link-group termination worker waiting in smc_cdc_wait_pend_tx_wr()
while close() waits for the same socket lock in smc_release(). With 64
connections, both builds closed cleanly.

I haven't found why the CDC completion never comes, and I haven't run a
peer that reuses its QPN. Dust, as I said before, the 508 count came
from a test-only change inside the writer, not from real connections.

Given that, would you rather keep the cap in smc_llc_fill_ext_v2() as
sent, or should I keep looking into the hang with the client bound?

Andrew
