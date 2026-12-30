Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621382;
	b=FMsmXlqXvPOeR9Q9RDyiz50ekKxbhJ0lhHmiqU10YJAMpzNdxyYTGTwdjmxnYVnT4WQ+
	 iootR2ZfVFxhFhxa6BHqDScsJ/z+sPbOnPSnUUSr2MbYSHr5NQX+Qukllkns1brdTovDY
	 MLxZALd1yevUXx4LyN3YpY4gGv53QnD6W2q+77OTBth/FKN6Oi+tsK9BV2IVWFgKZw1pt
	 2gQHM6xFn2mOJV3+dF8JAd2Iw1aZefMYzNfbqD9a7IkgJEAXjaK6uGa/AN7gadFPROKDZ
	 IF9azkzMXmIHLagPfcvfnpWO13X4K8+iEtbW3JxZJ2JaBuC0oay3ShxfBYfFnlCtz2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621382;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MUhuGY08K2366fceSPH9vegeHSold7sLt2JutwkD09g=;
	b=xC7ytdhKji3ettgnkA7Ds1cbMdth1mE3sGjnpRu4LMbty23KGDc6WzSBv3v9NaJglYgn
	 dGsaS9AlyJT6iIdQhGoWxFHFtdwFbM6Fa38kFX2z+uu9Rx3pXqTrkisw0+XlW4IwZTK+K
	 TVYMz9K8FNzJsj/4YRQ1JZ9CN5qLvlK4VlIJ9w10TyBZd8KAJ0L17dfQIJcthyWMWvVM8
	 NJk5QlW1n8L0uSyJROCHPHgVDAWPiZo++nFb5w20FN/tow1KkbImccCUrwGrGPrPtI7y6
	 riU8+gQpnvI/zJeQREJXY5qzPQGVK/ZPGA5RRL4xV6RDoGHqh+jbyiv59k+tbkeIWVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XaKzyM3f;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2E8606A68D;
	Wed, 30 Dec 2026 09:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F2E8606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XaKzyM3f
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798621373; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=MUhuGY08K2366fceSPH9vegeHSold7sLt2JutwkD09g=;
	b=XaKzyM3fhHidx140TTIW7yThzBex2LLaxWzuEFX6j4y411Q8ZIuLbAcZzzU9eRezkIrqALN3oaNFB1KaM1Sm0k4iYbMfVYpk1F2QS0zwf3+zM0q8nhxDZCeiusBoszgSBTU0vBftj4CGGMh4RKZFM8Xqqy3VfycT9Zzk2NNYkwU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XJ4xfJ9_1798621369;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XJ4xfJ9_1798621369 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 17:02:51 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org
Cc: Sourabh Jain <sourabhjain@linux.ibm.com>,
	"Oliver O'Halloran" <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>,
	Matt Evans <mattev@meta.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v4 2/9] PCI: Retain slot and bus references during resets
Date: Wed, 30 Dec 2026 17:02:27 +0800
Message-ID: <0d42ad72b260bcad500cd9ed903fdf85b9c27b04.1798619407.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798619407.git.jiangtianfeng@linux.alibaba.com>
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

Slot and subordinate bus objects can be destroyed while reset probing or
execution is outside the topology locks. Hold slot kobjects across the
probe/reset calls, snapshot bridge slot lists, and retain the subordinate
bus through slot and bus fallback paths.

Release every referenced slot on success, fallback and error paths,
including partial multi-slot acquisition and probe failures.

Add device-based probing helpers so VFIO and the public reset entry can
use the same referenced slot rather than reading dev->slot twice. Return
the referenced slot on probe failure as well, with explicit caller
ownership.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/pci.c   | 191 ++++++++++++++++++++++++++++++++++++++------
 drivers/pci/pci.h   |   1 +
 drivers/pci/slot.c  |   7 +-
 include/linux/pci.h |   3 +
 4 files changed, 177 insertions(+), 25 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..8cfa8003565c 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -4992,12 +4992,27 @@ static int pci_reset_hotplug_slot(struct hotplug_slot *hotplug, bool probe)
 
 static int pci_dev_reset_slot_function(struct pci_dev *dev, bool probe)
 {
-	if (dev->subordinate || !dev->slot ||
-	    dev->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET ||
-	    (dev->multifunction && !dev->slot->per_func_slot))
-		return -ENOTTY;
+	struct pci_slot *slot;
+	int rc;
 
-	return pci_reset_hotplug_slot(dev->slot->hotplug, probe);
+	mutex_lock(&pci_slot_mutex);
+	slot = dev->slot;
+	if (slot && !kobject_get_unless_zero(&slot->kobj))
+		slot = NULL;
+	mutex_unlock(&pci_slot_mutex);
+	if (dev->subordinate || !slot ||
+	    dev->dev_flags & PCI_DEV_FLAGS_NO_BUS_RESET ||
+	    (dev->multifunction && !slot->per_func_slot)) {
+		rc = -ENOTTY;
+	} else {
+		rc = pci_reset_hotplug_slot(slot->hotplug, probe);
+	}
+	if (slot) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(&slot->kobj);
+		mutex_unlock(&pci_slot_mutex);
+	}
+	return rc;
 }
 
 static u16 cxl_port_dvsec(struct pci_dev *dev)
@@ -5643,11 +5658,58 @@ static int pci_slot_reset(struct pci_slot *slot, bool probe)
  */
 int pci_probe_reset_slot(struct pci_slot *slot)
 {
-	return pci_slot_reset(slot, PCI_RESET_PROBE);
+	int rc;
+
+	mutex_lock(&pci_slot_mutex);
+	if (slot && !kobject_get_unless_zero(&slot->kobj))
+		slot = NULL;
+	mutex_unlock(&pci_slot_mutex);
+	rc = pci_slot_reset(slot, PCI_RESET_PROBE);
+	if (slot) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(&slot->kobj);
+		mutex_unlock(&pci_slot_mutex);
+	}
+	return rc;
 }
 EXPORT_SYMBOL_GPL(pci_probe_reset_slot);
 
-/**
+
+int pci_probe_reset_dev(struct pci_dev *pdev)
+{
+	struct pci_slot *slot;
+	int rc;
+
+	mutex_lock(&pci_slot_mutex);
+	slot = pdev->slot;
+	if (slot && !kobject_get_unless_zero(&slot->kobj))
+		slot = NULL;
+	mutex_unlock(&pci_slot_mutex);
+	rc = pci_probe_reset_slot(slot);
+	if (slot) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(&slot->kobj);
+		mutex_unlock(&pci_slot_mutex);
+	}
+	return rc;
+}
+EXPORT_SYMBOL_GPL(pci_probe_reset_dev);
+
+/* The caller owns and must put every non-NULL @slotp reference. */
+int pci_probe_reset_dev_slot(struct pci_dev *pdev, struct pci_slot **slotp)
+{
+	struct pci_slot *slot;
+
+	*slotp = NULL;
+	mutex_lock(&pci_slot_mutex);
+	slot = pdev->slot;
+	if (slot && !kobject_get_unless_zero(&slot->kobj))
+		slot = NULL;
+	mutex_unlock(&pci_slot_mutex);
+	*slotp = slot;
+	return pci_probe_reset_slot(slot);
+}
+EXPORT_SYMBOL_GPL(pci_probe_reset_dev_slot);/**
  * pci_try_reset_slot - Try to reset a PCI slot
  * @slot: PCI slot to reset
  *
@@ -5682,6 +5744,26 @@ static int pci_try_reset_slot(struct pci_slot *slot)
 	return rc;
 }
 
+static int pci_slot_reset_ref(struct pci_slot *slot, bool probe, bool try_reset)
+{
+	int rc;
+
+	mutex_lock(&pci_slot_mutex);
+	if (slot && !kobject_get_unless_zero(&slot->kobj))
+		slot = NULL;
+	mutex_unlock(&pci_slot_mutex);
+	if (try_reset)
+		rc = pci_try_reset_slot(slot);
+	else
+		rc = pci_slot_reset(slot, probe);
+	if (slot) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(&slot->kobj);
+		mutex_unlock(&pci_slot_mutex);
+	}
+	return rc;
+}
+
 static int pci_bus_reset(struct pci_bus *bus, bool probe)
 {
 	int ret;
@@ -5743,39 +5825,82 @@ static int pci_try_reset_bus(struct pci_bus *bus)
  */
 static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 {
-	struct pci_bus *bus = bridge->subordinate;
+	struct pci_bus *bus;
+	struct pci_slot **slots = NULL;
 	struct pci_slot *slot;
+	unsigned int nr_slots = 0, i;
 	int ret = 0;
 
+	bus = pci_bus_get(bridge->subordinate);
 	if (!bus)
 		return -ENOTTY;
 
 	mutex_lock(&pci_slot_mutex);
-	if (list_empty(&bus->slots))
-		goto bus_reset;
-
 	list_for_each_entry(slot, &bus->slots, list)
-		if (pci_probe_reset_slot(slot))
-			goto bus_reset;
-
+		nr_slots++;
+	if (!nr_slots || (restore && nr_slots > 1)) {
+		mutex_unlock(&pci_slot_mutex);
+		goto bus_reset;
+	}
+	slots = kcalloc(nr_slots, sizeof(*slots), GFP_KERNEL);
+	if (!slots) {
+		mutex_unlock(&pci_slot_mutex);
+		ret = -ENOMEM;
+		goto out_bus;
+	}
+	i = 0;
 	list_for_each_entry(slot, &bus->slots, list) {
+		if (!kobject_get_unless_zero(&slot->kobj))
+			break;
+		slots[i++] = slot;
+	}
+	if (i != nr_slots) {
+		while (i)
+			kobject_put(&slots[--i]->kobj);
+		mutex_unlock(&pci_slot_mutex);
+		kfree(slots);
+		ret = -EAGAIN;
+		goto out_bus;
+	}
+	mutex_unlock(&pci_slot_mutex);
+
+	for (i = 0; i < nr_slots; i++) {
+		ret = pci_slot_reset_ref(slots[i], PCI_RESET_PROBE, false);
+		if (ret)
+			goto out_fallback;
+	}
+	for (i = 0; i < nr_slots; i++) {
 		if (restore)
-			ret = pci_try_reset_slot(slot);
+			ret = pci_slot_reset_ref(slots[i], PCI_RESET_DO_RESET,
+						 true);
 		else
-			ret = pci_slot_reset(slot, PCI_RESET_DO_RESET);
-
+			ret = pci_slot_reset_ref(slots[i], PCI_RESET_DO_RESET,
+						 false);
 		if (ret)
 			break;
 	}
 
+	mutex_lock(&pci_slot_mutex);
+	for (i = 0; i < nr_slots; i++)
+		kobject_put(&slots[i]->kobj);
 	mutex_unlock(&pci_slot_mutex);
-	return ret;
-bus_reset:
-	mutex_unlock(&pci_slot_mutex);
+	kfree(slots);
+	goto out_bus;
 
+out_fallback:
+	mutex_lock(&pci_slot_mutex);
+	for (i = 0; i < nr_slots; i++)
+		kobject_put(&slots[i]->kobj);
+	mutex_unlock(&pci_slot_mutex);
+	kfree(slots);
+bus_reset:
 	if (restore)
-		return pci_try_reset_bus(bus);
-	return pci_bus_reset(bridge->subordinate, PCI_RESET_DO_RESET);
+		ret = pci_try_reset_bus(bus);
+	else
+		ret = pci_bus_reset(bus, PCI_RESET_DO_RESET);
+out_bus:
+	pci_bus_put(bus);
+	return ret;
 }
 
 /**
@@ -5788,6 +5913,12 @@ int pci_bus_error_reset(struct pci_dev *bridge)
 }
 EXPORT_SYMBOL_GPL(pci_bus_error_reset);
 
+
+int pci_bus_error_reset_locked(struct pci_dev *bridge)
+{
+	return pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
+}
+EXPORT_SYMBOL_GPL(pci_bus_error_reset_locked);
 int pci_try_reset_bridge(struct pci_dev *bridge)
 {
 	return pci_reset_bridge(bridge, PCI_RESET_RESTORE);
@@ -5813,8 +5944,20 @@ EXPORT_SYMBOL_GPL(pci_probe_reset_bus);
  */
 int pci_reset_bus(struct pci_dev *pdev)
 {
-	return (!pci_probe_reset_slot(pdev->slot)) ?
-	    pci_try_reset_slot(pdev->slot) : pci_try_reset_bus(pdev->bus);
+	struct pci_slot *slot;
+	int rc;
+
+	rc = pci_probe_reset_dev_slot(pdev, &slot);
+	if (!rc)
+		rc = pci_slot_reset_ref(slot, PCI_RESET_DO_RESET, true);
+	else
+		rc = pci_try_reset_bus(pdev->bus);
+	if (slot) {
+		mutex_lock(&pci_slot_mutex);
+		kobject_put(&slot->kobj);
+		mutex_unlock(&pci_slot_mutex);
+	}
+	return rc;
 }
 EXPORT_SYMBOL_GPL(pci_reset_bus);
 
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 77efa4c5c960..97060012eb7f 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -244,6 +244,7 @@ bool pci_reset_supported(struct pci_dev *dev);
 void pci_init_reset_methods(struct pci_dev *dev);
 int pci_bridge_secondary_bus_reset(struct pci_dev *dev);
 int pci_bus_error_reset(struct pci_dev *dev);
+int pci_bus_error_reset_locked(struct pci_dev *dev);
 int pci_try_reset_bridge(struct pci_dev *bridge);
 
 struct pci_cap_saved_data {
diff --git a/drivers/pci/slot.c b/drivers/pci/slot.c
index 897223f01f6a..a07680a37eec 100644
--- a/drivers/pci/slot.c
+++ b/drivers/pci/slot.c
@@ -215,7 +215,8 @@ static struct pci_slot *get_slot(struct pci_bus *parent, int slot_nr)
 	/* We already hold pci_slot_mutex */
 	list_for_each_entry(slot, &parent->slots, list)
 		if (slot->number == slot_nr) {
-			kobject_get(&slot->kobj);
+			if (!kobject_get_unless_zero(&slot->kobj))
+				return ERR_PTR(-EAGAIN);
 			return slot;
 		}
 
@@ -291,6 +292,10 @@ struct pci_slot *pci_create_slot(struct pci_bus *parent, int slot_nr,
 	 * but only if not already claimed.
 	 */
 	slot = get_slot(parent, slot_nr);
+	if (IS_ERR(slot)) {
+		err = PTR_ERR(slot);
+		goto err;
+	}
 	if (slot) {
 		if (hotplug) {
 			if (slot->hotplug) {
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 91f56604f9cc..307c7cb148da 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1495,7 +1495,10 @@ int __pci_reset_function_locked(struct pci_dev *dev);
 int pci_reset_function(struct pci_dev *dev);
 int pci_reset_function_locked(struct pci_dev *dev);
 int pci_try_reset_function(struct pci_dev *dev);
+extern struct mutex pci_slot_mutex;
 int pci_probe_reset_slot(struct pci_slot *slot);
+int pci_probe_reset_dev(struct pci_dev *pdev);
+int pci_probe_reset_dev_slot(struct pci_dev *pdev, struct pci_slot **slotp);
 int pci_probe_reset_bus(struct pci_bus *bus);
 int pci_reset_bus(struct pci_dev *dev);
 void pci_reset_secondary_bus(struct pci_dev *dev);
-- 
2.47.3

