Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312391;
	b=2r8T/aquA2QJqxYA6sjB9NXgdbcONH2BJ4ZcZROZA2DL3VqWBkD1em71pQnpld/hBNL2
	 KLNS1sDG74mCvPW9kPbdvLuRkSVU3ETmK8QE7urdAPPIUHKs9F/VR/5svoih+Z+Z6emmf
	 e2qWTch799oji3rdidra+ODITBBp+p30Kl8jnKd96DPrK9CECLlOaCFDpvAi8BTRqB8es
	 94ArHinJA2VCgYdGjY58yY+5lCYlpSwo4rhAFtmTYwVnJPiSow6VpS/CGnQAkR0LQQuH6
	 sOYzRfLHdmyqJm+qc4WISmwgVfoJUyocQfkKvuml6n28+f4jpszmJCQ2FiJC3fOdmTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fps9f/8OGdhHkSnAYU037RdcAYrD/3A7VVIte/ZpE2o=;
	b=vlltZkPFB/xQI93907HK7zjlJ6CX8Qgc5eXZ6VgvweryW/1tsZRNWe43B6JDK4GsdPsO
	 jnG1+29tqRgN5iPNymUGg08Z4ABmS7oH8htZ2Et0I9xxhbtma1ycNGLrfc5XWEj1ZEXsK
	 U5MvAhBQE2wcXShR/jcnytVjPiijYsHIzO2UXLKZvuO1XxHEEHszBdZo9YbTvCJSgKzqB
	 rrGcHg3Py5MXN4Rhrid4NlF5VubpNRdJgDImhgWRkAmYRXjWesQysSxa5KDf74d9NPL3j
	 1JMFZWZumH5LG5K2AUGTt2nnoNZbcpp7c5+2N5qwaaoHC7MHL8y4SGLrHPpNFYFo20g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozLoqs0f;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1E8606A32C
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 15:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD1E8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozLoqs0f
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so9306946c88.0
        for <linux-s390@vger.kernel.org>; Thu, 03 Dec 2026 07:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312390; x=1796917190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fps9f/8OGdhHkSnAYU037RdcAYrD/3A7VVIte/ZpE2o=;
        b=ozLoqs0fgfH4JgYLXFmzTlCi5OZm4R1fZRH0KBDZOa+dxmBj0FrVw/NwbpcoTRJ8TL
         ++oJPloOMxEDSaL3QpwjGny03gm1FYcLy8q+N0hjKwpec/UQt8/J4n26Pl2kEJ71TR9A
         QKzTOzELrsEx39ghf82DnA+mgNGr6wffU/4iTU1CLXhZrZE1KhNkhJPwD8lpG2MrKs9r
         tFNsvVeR84YKM7pt+4ebK+DQ/fs/pEwlTDWeHB5wversMo0PJFLDhPqLDa2dUC/WacDY
         njP7+DtZhDFSSx6wQ2QMKAbONXhGWLZQr4jFfEIEn436Np0MxANljr2vvnp4dUNdG9SV
         ryPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312390; x=1796917190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fps9f/8OGdhHkSnAYU037RdcAYrD/3A7VVIte/ZpE2o=;
        b=OcyMKGtWtxsM+M3TzjdTmkVGAGZjmrrviNnCaUBAHBnjQAoRI8Pdt/2LPoKvVrQ6LA
         54whYONJnZ24GDUTgB9e/RDy++UBXpIit8tV1RdP253jKPojVjkbNuRQxK/V2G0ra0kD
         ZrkoANslx8r7fQd3pNB6fWJitEAnPlYf0QOsHRqZ5OhzE020eR/AZqqM+fVty6tBn3a4
         dPR4Roao34b2cCxJQpHKpDLQfmZIsDdNheyYYeHm8QNmRT3h9/JEZ7Wa8BK75OJpThaX
         6aoyFbd0sXexDPz58m7MdPifMI9MmdRFYTpN3X++kaaHwRGOpXN5JKOkS0i0QCtKOqcd
         g+pg==
X-Forwarded-Encrypted: i=1; AL+hErHlaGZAR+dBZ5J4+FEDblZhNFhfyf0emFdcdjnpqfvSwldJ9HDfSq6U2X+wmaVXIY56bNZcMGgi2T/J@vger.kernel.org
X-Gm-Message-State: APuU4Z9p0AhNIpAy5FL9cCGaeKlhJxezxzPXxmOKb/bGTvf0PdhNLRbx
	6YbjbbfDmKyB5rS0TPY1/UpqF4vvSCmsp+ubEmqR9s1G2zb3qVkA5Rj4
X-Gm-Gg: AZFdTZdVrlpeP1RpeQz4USXhtt3qUMY0EGQ/XFYlHxY6Byq+585Nszf3JyBqT7+ajnD
	h33u+ZhOAdfmjpobvTkkJVtXgMvQjiTj/M4hj9Zf8BsjDy4yFbfWdhjmtMNiW+S3YuhPClZssNd
	yrnvYHoNZny4b0MQeXU9lMN7uSyMElU4/2G20tgPkyTlNOcJ5jq2jJrEgwnxlTklAiQ1aCCJJsL
	T3xPqPgeu/1b51aiKcZjGfrkkX1ilEgiXLmocXYkBVVPLA+7284PlN+75zHCXOI5Z5nHwCzmO0o
	iU+RWvSqKWVPiEKfeucE2A7XIhCzx1+ZpwYfEirNnx0lp2UPWAebTM7IFeoWggyl4RxUQaZS95R
	Z4oKU08afJIro+6reObWBrQ3ARRk69CqDwP1FdpA/I7G2+5NbyYys3oj2W9e3ej2+6DT2ROyPFd
	y0UdbVA0DbW41ElnijkJQsMsHQRDueLXonEBW2ftcLgMrMh8DHNPYbHRv8fT7n784lc/fU9nktR
	E/Z34ysrJp6OligHjAaAcO7F/J8+tKeOuFvbJN4nQUXLffTvzoQG1uk7PI4fPs5SItwIb3uEtUs
	5tubhryDTHpjOPQLex8cgzchw7gynl+TTmE9rUB/VL1HupfbaVfWWn/VVmGkIAqa82n0lWRVrPk
	3qTsYgWpt1BuBb7zptg==
X-Received: by 2002:a05:7022:285:20b0:1a9:f97a:34d with SMTP id a92af1059eb24-1b5763bcdc0mr33759047c88.13.1796312389578;
        Thu, 03 Dec 2026 07:39:49 -0800 (PST)
Received: from zorinLS.. ([2804:19c:2591:7000:8394:f950:9202:6c9b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm129329352c88.5.2026.12.03.07.39.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:39:49 -0800 (PST)
From: Ermenson Junior <ermenson.sec@gmail.com>
To: alibuda@linux.alibaba.com,
	dust.li@linux.alibaba.com,
	sidraya@linux.ibm.com,
	mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com,
	guwen@linux.alibaba.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: [PATCH net-next v2 3/4] net/smc: set a new link's peer gid and mac at creation
Date: Thu,  3 Dec 2026 12:35:13 -0300
Message-ID: <20261203153514.1440337-4-ermenson.sec@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203153514.1440337-1-ermenson.sec@gmail.com>
References: <20261203153514.1440337-1-ermenson.sec@gmail.com>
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

smcr_link_init() leaves lnk->peer_gid and lnk->peer_mac zero. They are
filled only once the peer's CLC accept or confirm has been processed, by
smc_link_save_peer_info(), which copies them out of smc_init_info. Both
values are already in smc_init_info when the link is created, so set them
there. This changes when the fields become valid, not what they hold.
peer_qpn, peer_psn and peer_mtu come from the CLC message and stay where
they are.

The add-link paths pass a zeroed smc_init_info, so the new link gets zeros
as before, and smc_llc_save_add_link_info() fills both from the ADD_LINK
message straight after.

No reader changes behaviour: the QP is programmed from the gid only after
the peer info is saved, smcr_lgr_match() looks at active links, and the
netlink and diag paths display the field.

Signed-off-by: Ermenson Junior <ermenson.sec@gmail.com>
---
 net/smc/smc_core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c142..d265e83f1845 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -824,6 +824,15 @@ int smcr_link_init(struct smc_link_group *lgr, struct smc_link *lnk,
 		lnk->wr_rx_sge_cnt = 1;
 		lnk->wr_rx_buflen = SMC_WR_BUF_SIZE;
 	}
+	/* peer_qpn, peer_psn and peer_mtu come from the peer's CLC CONFIRM and
+	 * are filled later by smc_link_save_peer_info(). The gid and the mac are
+	 * already in ini here, and smc_link_save_peer_info() copies them from the
+	 * same fields, so this changes when they become valid and not what they
+	 * hold. The add-link callers pass a zeroed ini and overwrite both in
+	 * smc_llc_save_add_link_info() straight after.
+	 */
+	memcpy(lnk->peer_gid, ini->peer_gid, SMC_GID_SIZE);
+	memcpy(lnk->peer_mac, ini->peer_mac, sizeof(lnk->peer_mac));
 	get_device(&lnk->smcibdev->ibdev->dev);
 	atomic_inc(&lnk->smcibdev->lnk_cnt);
 	refcount_set(&lnk->refcnt, 1); /* link refcnt is set to 1 */
-- 
2.43.0

